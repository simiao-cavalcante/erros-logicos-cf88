"""Deterministic checks over data/cf88.json. Output: data/findings_mech.json

Classes:
  numeracao   – duplicated / skipped / out-of-order labels (LC 95/1998, art. 10-12)
  remissao    – internal reference to a provision that does not exist or is revoked
  pontuacao   – list punctuation broken by amendment (penultimate '.' / last ';' / missing 'e')
  texto       – repeated words, unbalanced parentheses/quotes
"""
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
units = [u for u in json.loads((ROOT / "data" / "cf88.json").read_text()) if u["tipo"] != "orfao"]
by_id = {u["id"]: u for u in units}
findings = []


def F(classe, sub, uid, msg, **kw):
    findings.append(dict(classe=classe, sub=sub, id=uid, msg=msg, **kw))


# ---------- helpers ----------
ROMAN = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}


def roman(s):
    tot = 0
    for i, ch in enumerate(s):
        v = ROMAN[ch]
        tot += -v if i + 1 < len(s) and ROMAN[s[i + 1]] > v else v
    return tot


def to_roman(n):
    out = ""
    for v, r in [(100, "C"), (90, "XC"), (50, "L"), (40, "XL"), (10, "X"), (9, "IX"), (5, "V"), (4, "IV"), (1, "I")]:
        while n >= v:
            out += r
            n -= v
    return out


def split_label(lbl, kind):
    """returns (base:int, suffix:str)"""
    m = re.match(r"([A-Za-z0-9]+?)(-[A-Z]{1,2})?$", lbl)
    base, suf = m.group(1), (m.group(2) or "")[1:]
    if kind == "inc":
        return roman(base), suf
    if kind == "ali":
        # pre-2009 orthography: k, w, y are not letters of the alphabet
        return ord(base) - 96, suf
    return int(base), suf


def parent_of(uid):
    return uid.rsplit(":", 1)[0]


def is_revoked(u):
    return u["revogado"] or bool(re.match(r"^\(?\s*revogad", u["texto"], re.I))


# ---------- 1. numbering ----------
def seq_check(labels, kind, where):
    """labels: list of (label, uid) in document order"""
    seen = {}
    prev = None
    for lbl, uid in labels:
        if lbl in seen:
            F("numeracao", "duplicado", uid, f"Rótulo {kind} '{lbl}' repetido em {where}")
            continue
        seen[lbl] = uid
        cur = split_label(lbl, kind)
        if prev is not None:
            pb, ps = prev
            cb, cs = cur
            ok = False
            if cs == "":
                ok = cb == pb + 1 or (kind == "ali" and cb == pb + 2 and chr(96 + pb + 1) in "kwy")
            else:
                # suffix: same base as prev, next letter (or 'A' after plain)
                if cb == pb:
                    ok = (ps == "" and cs == "A") or (ps and len(cs) == len(ps) and ord(cs[-1]) == ord(ps[-1]) + 1) or (ps == "Z" and cs == "AA")
            if not ok:
                F("numeracao", "salto_ou_ordem", uid, f"Sequência {kind} em {where}: '{fmt(prev, kind)}' seguido de '{lbl}'")
        prev = cur


def fmt(t, kind):
    b, s = t
    base = to_roman(b) if kind == "inc" else chr(96 + b) if kind == "ali" else str(b)
    return base + (f"-{s}" if s else "")


for parte in ("CF", "ADCT"):
    arts = []
    for u in units:
        if u["parte"] == parte and u["tipo"] == "caput":
            arts.append((u["art"], u["id"]))
    seq_check(arts, "art", parte)

children = defaultdict(list)
for u in units:
    if u["tipo"] == "caput":
        continue
    children[(parent_of(u["id"]) if u["tipo"] != "par" else f'{u["parte"]}:art{u["art"]}', u["tipo"])].append(u)

for (par_id, kind), lst in children.items():
    if kind == "par":
        lbls = [(u["rotulo"][3:], u["id"]) for u in lst]
        uniq = [l for l in lbls if l[0] == "unico"]
        nums = [l for l in lbls if l[0] != "unico"]
        if uniq and nums:
            F("numeracao", "unico_com_numerados", uniq[0][1], f"'Parágrafo único' coexiste com §§ numerados em {par_id}")
        if len(uniq) > 1:
            F("numeracao", "duplicado", uniq[1][1], f"Dois 'Parágrafo único' em {par_id}")
        if nums and split_label(nums[0][0], "par") != (1, ""):
            F("numeracao", "salto_ou_ordem", nums[0][1], f"Primeiro § de {par_id} é '{nums[0][0]}'")
        seq_check(nums, "par", par_id)
        if len(nums) == 1 and nums[0][0] == "1" and not uniq:
            F("numeracao", "paragrafo_unico_numerado", nums[0][1], f"{par_id} tem apenas § 1º (LC 95, art. 10, III: deveria ser 'Parágrafo único')")
    elif kind in ("inc", "ali"):
        key = "inc" if kind == "inc" else "ali"
        lbls = [(u["rotulo"][3:], u["id"]) for u in lst]
        if lbls and split_label(lbls[0][0], key) != (1, "") and not is_revoked(lst[0]):
            F("numeracao", "salto_ou_ordem", lbls[0][1], f"Primeiro {key} de {par_id} é '{lbls[0][0]}'")
        seq_check(lbls, key, par_id)

# ---------- 2. list punctuation ----------
# A list item is "terminal" if it is the last live item of its list AND its parent is terminal too
# (or the parent is a caput/§). Terminal items should end in '.', the others in ';' (or ':' when they open a sub-list).
def live_items(par_id, kind):
    return [u for u in children.get((par_id, kind), []) if not is_revoked(u) and u["texto"].strip(" .;:-")]


def is_terminal(u):
    kind = u["tipo"]
    pid = parent_of(u["id"])
    sib = live_items(pid, kind)
    if not sib or sib[-1]["id"] != u["id"]:
        return False
    parent = by_id.get(pid)
    if parent is None or parent["tipo"] in ("caput", "par"):
        return True
    return is_terminal(parent)


for (par_id, kind), lst in children.items():
    if kind not in ("inc", "ali"):
        continue
    live = live_items(par_id, kind)
    if len(live) < 2:
        continue
    parent = by_id.get(par_id) or by_id.get(par_id + ":caput")
    if parent is not None and not parent["texto"].rstrip().endswith(":"):
        continue  # parent is not an enumeration lead-in (e.g. incisos with full sentences)
    for i, u in enumerate(live):
        t = u["texto"].rstrip()
        if t.endswith(":"):
            continue
        term = is_terminal(u)
        nxt = live[i + 1] if i + 1 < len(live) else None
        if not term and t.endswith("."):
            added = [n for n in (nxt["notas"] if nxt else []) if re.search(r"Inclu|Acrescent", n)]
            F("pontuacao", "ponto_no_meio", u["id"],
              f"Item não-final termina com ponto: «…{t[-70:]}»" + (f" — o item seguinte foi {added[0]}" if added else ""))
        if term and re.search(r";\s*(e|ou)?$", t):
            F("pontuacao", "fim_de_lista_sem_ponto", u["id"], f"Último item vigente da enumeração termina com ';': «…{t[-70:]}»")

# ---------- 3. text slips ----------
STOP_OK = {"se", "nos"}
for u in units:
    t = u["texto"]
    for m in re.finditer(r"\b(\w{1,})\s+\1\b", t, re.I):
        w = m.group(1).lower()
        if w.isdigit() or w in STOP_OK:
            continue
        F("texto", "palavra_repetida", u["id"], f"Palavra repetida «{m.group(0)}»: «…{t[max(0,m.start()-50):m.end()+30]}…»")
    if t.count("(") != t.count(")"):
        F("texto", "parenteses", u["id"], f"Parênteses desbalanceados: «{t[:160]}»")
    if t.count("“") != t.count("”") or t.count('"') % 2:
        F("texto", "aspas", u["id"], f"Aspas desbalanceadas: «{t[:160]}»")
    tn = re.sub(r"\s+([,;:.])", r"\1", t)
    for m in re.finditer(r"([,;:])\1|,[.;]|;[,.]", tn):
        F("texto", "pontuacao_dupla", u["id"], f"Pontuação dupla «{m.group(0)}»: «…{tn[max(0,m.start()-60):m.end()+30]}…»")

(ROOT / "data" / "findings_mech.json").write_text(json.dumps(findings, ensure_ascii=False, indent=1))
from collections import Counter

print(Counter((f["classe"], f["sub"]) for f in findings))
