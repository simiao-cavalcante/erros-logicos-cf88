"""Extract internal cross-references from CF/88 + ADCT and resolve them.

Output: data/refs.json (every reference found, with resolution) and appends remissao findings
to data/findings_refs.json
"""
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
units = [u for u in json.loads((ROOT / "data" / "cf88.json").read_text()) if u["tipo"] != "orfao"]
by_id = {u["id"]: u for u in units}
arts = defaultdict(set)  # parte -> set(art labels)
for u in units:
    if u["tipo"] == "caput":
        arts[u["parte"]].add(u["art"])

ROMAN_RE = r"[IVXLC]+(?:-[A-Z]{1,2})?"
NUM = r"\d+(?:\.\d+)?\s*[º°o]?(?:-[A-Z]{1,2})?"
SEP = r"(?:\s*,\s*(?:e\s+|ou\s+)?|\s+e\s+|\s+ou\s+|\s+a\s+)"
LET = r"[\"“”']?[a-z][\"“”']?"


def nnum(s):
    s = re.sub(r"\s*[º°o]", "", s.strip())
    return s.replace(".", "")


def roman_to_int(s):
    R = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}
    t = 0
    for i, c in enumerate(s):
        v = R[c]
        t += -v if i + 1 < len(s) and R[s[i + 1]] > v else v
    return t


def int_to_roman(n):
    out = ""
    for v, r in [(100, "C"), (90, "XC"), (50, "L"), (40, "XL"), (10, "X"), (9, "IX"), (5, "V"), (4, "IV"), (1, "I")]:
        while n >= v:
            out += r
            n -= v
    return out


# ---- tail parser: after "art." / "arts." ----
TOK = re.compile(
    r"\s*(?P<sep>,|\be\b|\bou\b|\ba\b)?\s*(?:(?P<par>§§?\s*" + NUM + r")|(?P<caput>caput)|(?P<art>" + NUM + r")(?![\d])|(?P<inc>" + ROMAN_RE + r")(?![A-Za-zÀ-ú])|(?P<ali>[\"“]?[a-z][\"”]?)(?![A-Za-zÀ-ú]))"
)


def parse_tail(text, pos):
    """parse 'N, § 1º, III, a, e M, § 2º' starting at pos (just after 'art.'/'arts.'). Returns list of refs and end pos.
    each ref: dict(art, par, inc, ali, rng)"""
    refs = []
    cur = None
    first = True
    last_level = None
    range_from = None
    while True:
        m = TOK.match(text, pos)
        if not m:
            break
        sep = m.group("sep")
        if not first and not sep:
            break
        if m.group("art") and (first or (last_level in ("art", "par", "inc", "ali", "caput") and sep)):
            # a bare number after a sep: new article (unless we are after a § where it could be another §)
            if not first and last_level == "par" and sep in ("e", "ou", "a", ","):
                # '§§ 1º e 2º' or '§ 1º, 2º' -> another paragraph of same art
                if cur and re.match(r"\d", m.group("art")) and "º" in m.group(0) or (cur and sep in ("e", "a", "ou") and last_level == "par"):
                    p = nnum(m.group("art"))
                    if sep == "a" and cur.get("par"):
                        cur = dict(cur, par=p, rng=("par", cur["par"], p))
                    else:
                        cur = dict(cur, par=p, inc=None, ali=None, rng=None)
                    refs.append(cur)
                    pos = m.end()
                    first = False
                    continue
            a = nnum(m.group("art"))
            if sep == "a" and cur:
                cur = dict(art=a, par=None, inc=None, ali=None, rng=("art", cur["art"], a))
            else:
                cur = dict(art=a, par=None, inc=None, ali=None, rng=None)
            refs.append(cur)
            last_level = "art"
        elif m.group("par") and cur is not None:
            p = nnum(re.sub(r"§§?\s*", "", m.group("par")))
            cur = dict(cur, par=p, inc=None, ali=None, rng=None)
            refs.append(cur)
            last_level = "par"
        elif m.group("caput") and cur is not None:
            last_level = "caput"
        elif m.group("inc") and cur is not None and not first:
            i = m.group("inc")
            if sep == "a" and cur.get("inc"):
                cur = dict(cur, inc=i, ali=None, rng=("inc", cur["inc"], i))
            else:
                cur = dict(cur, inc=i, ali=None, rng=None)
            refs.append(cur)
            last_level = "inc"
        elif m.group("ali") and cur is not None and last_level in ("inc", "ali") and not first and not (
            m.group("ali") in ("e", "a", "o") and not re.match(r"\s*(?:[,;.)]|$)", text[m.end():])
        ):
            a = m.group("ali").strip("\"“”'")
            cur = dict(cur, ali=a, rng=None)
            refs.append(cur)
            last_level = "ali"
        else:
            break
        pos = m.end()
        first = False
    # keep the most specific refs only: drop a ref that is a prefix of a following more specific ref
    out = []
    for i, r in enumerate(refs):
        nxt = refs[i + 1] if i + 1 < len(refs) else None
        if nxt and nxt["art"] == r["art"] and (
            (r["par"] is None and r["inc"] is None and (nxt["par"] or nxt["inc"]))
            or (r["par"] and nxt["par"] == r["par"] and r["inc"] is None and nxt["inc"])
            or (r["inc"] and nxt["inc"] == r["inc"] and r["ali"] is None and nxt["ali"])
        ) and not nxt.get("rng"):
            continue
        out.append(r)
    return out, pos


EXTERNAL = re.compile(
    r"^\s*,?\s*(?:d[aoe]s?|n[ao]s?)\s+(?:referid[ao]s?\s+|mesm[ao]\s+)?(?:Lei|Decreto|Emenda|C[óo]digo|Constitui[çc][ãa]o\s+(?:de|Federal\s+de|anterior|Estadual)|Regimento|Ato\s+Institucional|Medida|Resolu|Consolida|Estatuto|Conven)",
    re.I,
)
TO_CF = re.compile(r"^\s*,?\s*(?:desta\s+Constitui[çc][ãa]o|da\s+Constitui[çc][ãa]o(?:\s+Federal)?(?!\s+(?:de|anterior)))", re.I)
TO_ADCT = re.compile(r"^\s*,?\s*(?:(?:ambos|ambas|todos|todas)\s+)?(?:deste\s+Ato|do\s+Ato\s+das\s+Disposi)", re.I)
HIST = re.compile(r"reda[çc][ãa]o\s+(?:anterior|original|vigente|dada)|vigente\s+(?:à|a|na)|antes\s+d[aeo]|revogad|anterior(?:mente)?\s+[àa]|até\s+a\s+(?:data|promulga)", re.I)


def expand(r):
    """expand ranges into concrete refs"""
    if not r.get("rng"):
        return [r]
    lvl, a, b = r["rng"]
    out = []
    if lvl == "art":
        try:
            ia, ib = int(re.match(r"\d+", a).group()), int(re.match(r"\d+", b).group())
        except Exception:
            return [r]
        for n in range(ia, ib + 1):
            out.append(dict(r, art=str(n), rng=None))
    elif lvl == "par":
        try:
            ia, ib = int(re.match(r"\d+", a).group()), int(re.match(r"\d+", b).group())
        except Exception:
            return [r]
        for n in range(ia, ib + 1):
            out.append(dict(r, par=str(n), rng=None))
    elif lvl == "inc":
        try:
            ia, ib = roman_to_int(a.split("-")[0]), roman_to_int(b.split("-")[0])
        except Exception:
            return [r]
        for n in range(ia, ib + 1):
            out.append(dict(r, inc=int_to_roman(n), rng=None))
    return out


def _n(x):
    return re.sub(r"[\s º°]", "", x) if isinstance(x, str) else x


def target_id(parte, r):
    r = {k: _n(v) for k, v in r.items()}
    pid = f"{parte}:art{r['art']}"
    if r.get("par"):
        p = "parunico" if r["par"] == "unico" else f"par{r['par']}"
        pid += f":{p}"
    if r.get("inc"):
        pid += f":inc{r['inc']}"
    if r.get("ali"):
        pid += f":ali{r['ali']}"
    if not (r.get("par") or r.get("inc") or r.get("ali")):
        pid += ":caput"
    return pid


def resolve(parte, r):
    """returns (status, unit_or_None, resolved_id). status: ok | revogado | inexistente_art | inexistente_sub"""
    r = {k: _n(v) for k, v in r.items()}
    if r["art"] not in arts[parte]:
        return "inexistente_art", None, target_id(parte, r)
    tid = target_id(parte, r)
    u = by_id.get(tid)
    if u is None and r.get("par") == "1" and not r.get("inc"):
        u = by_id.get(tid.replace(":par1", ":parunico"))
    if u is None and r.get("inc") and not r.get("par"):
        # inciso of a paragraph cited as 'art. X, III'? try any
        cands = [k for k in by_id if k.startswith(f"{parte}:art{r['art']}:") and k.endswith(f":inc{r['inc']}" + (f":ali{r['ali']}" if r.get("ali") else ""))]
        if len(cands) == 1:
            u = by_id[cands[0]]
    if u is None:
        return "inexistente_sub", None, tid
    rev = u["revogado"] or bool(re.match(r"^\(?\s*revogad", u["texto"], re.I))
    # also revoked if ancestor revoked
    anc = tid
    while not rev and ":" in anc:
        anc = anc.rsplit(":", 1)[0]
        a = by_id.get(anc) or by_id.get(anc + ":caput")
        if a is not None and a["revogado"]:
            rev = True
    return ("revogado" if rev else "ok"), u, u["id"]


ART_HEAD = re.compile(r"\b[Aa]rts?\.\s*(?=\d)")
PREFIX = re.compile(
    r"(?:(?:al[íi]neas?\s+(?P<ali>" + LET + r"(?:" + SEP + LET + r")*)\s+d[oa]s?\s+)?(?:incisos?\s+(?P<inc>" + ROMAN_RE + r"(?:" + SEP + ROMAN_RE + r")*)\s+d[oa]s?\s+)?(?:(?P<caput>caput)\s+d[oa]s?\s+|§§?\s*(?P<par>" + NUM + r"(?:" + SEP + NUM + r")*)\s+d[oa]s?\s+|par[áa]grafo\s+(?P<pu>[úu]nico)\s+d[oa]s?\s+)?)$",
    re.I,
)


def split_list(s, kind):
    if not s:
        return []
    out = []
    for part in re.split(r"\s*,\s*(?:e\s+|ou\s+)?|\s+e\s+|\s+ou\s+", s):
        part = part.strip("\"“”' ")
        if not part:
            continue
        rng = re.split(r"\s+a\s+", part)
        if len(rng) == 2 and kind == "inc":
            x, y = [roman_to_int(v.split("-")[0]) for v in rng]
            out += [int_to_roman(n) for n in range(x, y + 1)]
        elif len(rng) == 2 and kind == "par":
            x, y = [int(re.match(r"\d+", v).group()) for v in rng]
            out += [str(n) for n in range(x, y + 1)]
        else:
            out.append(part)
    return out


def extract(u):
    t = u["texto"]
    found = []
    for m in ART_HEAD.finditer(t):
        tail, end = parse_tail(t, m.end())
        if not tail:
            continue
        after = t[end:end + 80]
        if EXTERNAL.match(after):
            continue
        if TO_ADCT.match(after):
            parte = "ADCT"
            explicit = True
        elif TO_CF.match(after):
            parte = "CF"
            explicit = True
        else:
            parte = u["parte"]
            explicit = u["parte"] == "CF"
        # prefix (applies to the first art in the tail only)
        before = t[max(0, m.start() - 160): m.start()]
        pm = PREFIX.search(before)
        refs = []
        for k, r in enumerate(tail):
            if k == 0 and pm and pm.group(0).strip():
                pars = split_list(pm.group("par"), "par") or (["unico"] if pm.group("pu") else [None])
                incs = split_list(pm.group("inc"), "inc") or [None]
                alis = split_list(pm.group("ali"), "ali") or [None]
                for p in pars:
                    for i in incs:
                        for a in alis:
                            refs.append(dict(r, par=p or r["par"], inc=i or r["inc"], ali=a or r["ali"]))
            else:
                refs.append(r)
        for r in refs:
            for rr in expand(r):
                found.append((parte, explicit, rr, t[max(0, m.start() - 60): end + 40]))
    return found


_L = LET + r"(?![A-Za-zÀ-ú])"
_R = ROMAN_RE + r"(?![A-Za-zÀ-ú])"
REL_ITEM = r"(?:(?i:al[íi]neas?)\s+(?P<ali>" + _L + r"(?:" + SEP + _L + r")*)|(?i:incisos?)\s+(?P<inc>" + _R + r"(?:" + SEP + _R + r")*)|§§?\s*(?P<par>" + NUM + r"(?:" + SEP + NUM + r")*)|(?P<pu>(?i:par[áa]grafo\s+[úu]nico)))"
REL_CHAIN = re.compile(r"\b(?:" + REL_ITEM.replace("?P<", "?P<a_") + r")(?:\s+d[oa]s?\s+(?:caput|" + REL_ITEM.replace("?P<", "?P<b_") + r"))?(?:\s+d[oa]s?\s+(?:caput|" + REL_ITEM.replace("?P<", "?P<c_") + r"))?")
ABS_AFTER = re.compile(r"^\s*,?\s*(?:d[aoe]s?|n[ao]s?)\s+arts?\.|^\s*,?\s*d[oa]s?\s+(?:caput\s+d[oa]s?\s+)?arts?\.", re.I)
FWD_TAIL = re.compile(r"^\s*,?\s*(?:deste\s+artigo|deste\s+par[áa]grafo|deste\s+inciso|do\s+caput|anterior)", re.I)


def extract_relative(u):
    """references with no article number: resolve against the current article"""
    t = u["texto"]
    out = []
    for m in REL_CHAIN.finditer(t):
        after = t[m.end(): m.end() + 80]
        if ABS_AFTER.match(after) or EXTERNAL.match(after) or TO_CF.match(after) or TO_ADCT.match(after):
            continue
        if re.match(r"^\s*,?\s*(?:d[oa]s?\s+)?(?:referid[oa]|mesm[oa])\b", after, re.I) or re.search(r"referid[oa]s?\s*$", t[max(0, m.start() - 15): m.start()], re.I):
            continue
        if re.match(r"^\s*(?:e|ou)\s+(?:[oa]s?\s+|n[oa]s?\s+)?(?:incisos?|al[íi]neas?|§|caput)[^;]{0,50}?d[oa]s?\s+(?:caput\s+d[oa]s?\s+)?arts?\.", after, re.I):
            continue
        # skip if the chain itself is inside an 'art.' tail: preceded by 'art. N, '
        if re.search(r"arts?\.\s*[\d.]+[º°o]?(?:-[A-Z]{1,2})?(?:\s*(?:,|e)\s*[^;:]{0,70})?\s*,?\s*$", t[max(0, m.start() - 90): m.start()]):
            continue
        if re.search(r"\bno\s+do\s+$", t[max(0, m.start() - 8): m.start()]):
            continue  # elliptical 'no do inciso II' (refers to an article named earlier in the sentence)
        if re.match(r"\s*(?:anterior|seguinte)", after):
            continue  # 'inciso anterior' etc: positional, skip
        g = {k: v for k, v in m.groupdict().items() if v}
        lv = {}
        for pref in ("a_", "b_", "c_"):
            for key in ("ali", "inc", "par", "pu"):
                if pref + key in g:
                    lv[key] = g[pref + key]
        caput = bool(re.search(r"\bcaput\b", m.group(0), re.I))
        pi = re.search(r"incisos?\s+(" + ROMAN_RE + r")\s*,\s*$", t[max(0, m.start() - 20): m.start()])
        if pi and lv.get("ali") and not lv.get("inc"):
            lv["inc"] = pi.group(1)
        pars = split_list(lv.get("par"), "par") or (["unico"] if lv.get("pu") else [None])
        incs = split_list(lv.get("inc"), "inc") or [None]
        alis = split_list(lv.get("ali"), "ali") or [None]
        for p in pars:
            for i in incs:
                for a in alis:
                    out.append((dict(art=u["art"], par=p, inc=i, ali=a, rng=None), caput, t[max(0, m.start() - 50): m.end() + 40]))
    return out


def resolve_relative(u, r, caput):
    """try the closest context first: same § / same inciso, then the caput"""
    parte = u["parte"]
    parts = u["id"].split(":")
    ctx_par = next((x[3:] for x in parts if x.startswith("par")), None)
    ctx_inc = next((x[3:] for x in parts if x.startswith("inc")), None)
    cands = []
    if r["par"] is None and not caput and ctx_par and (r["inc"] or r["ali"]):
        cands.append(dict(r, par=ctx_par if ctx_par != "unico" else "unico"))
    if r["ali"] and not r["inc"] and ctx_inc:
        cands.append(dict(r, inc=ctx_inc, par=r["par"] or (ctx_par if not caput else None)))
    cands.append(r)
    best = None
    for c in cands:
        st, tu, tid = resolve(parte, c)
        if st == "ok":
            return st, tu, tid
        if best is None or (best[0].startswith("inexistente") and st == "revogado"):
            best = (st, tu, tid)
    return best


all_refs = []
findings = []
for u in units:
    if u["revogado"]:
        continue
    for parte, explicit, r, ctx in extract(u):
        st, tu, tid = resolve(parte, r)
        alt = None
        if st != "ok" and not explicit and u["parte"] == "ADCT":
            st2, tu2, tid2 = resolve("CF", r)
            if st2 == "ok" or (st2 == "revogado" and st.startswith("inexistente")):
                st, tu, tid, alt = st2, tu2, tid2, "CF"
        rec = dict(src=u["id"], parte_alvo=alt or parte, explicito=explicit, ref=r, status=st, alvo=tid, ctx=ctx)
        all_refs.append(rec)
        if st != "ok":
            hist = bool(HIST.search(u["texto"]))
            findings.append(dict(classe="remissao", sub=st + ("_contexto_historico" if hist else ""), id=u["id"], alvo=tid,
                                 msg=f"Remissão a {tid} ({st}) — «…{ctx}…»"))

    for r, caput, ctx in extract_relative(u):
        st, tu, tid = resolve_relative(u, r, caput)
        all_refs.append(dict(src=u["id"], parte_alvo=u["parte"], explicito=False, relativo=True, ref=r, status=st, alvo=tid, ctx=ctx))
        if st != "ok":
            hist = bool(HIST.search(u["texto"]))
            findings.append(dict(classe="remissao", sub=st + "_relativa" + ("_contexto_historico" if hist else ""), id=u["id"], alvo=tid,
                                 msg=f"Remissão relativa a {tid} ({st}) — «…{ctx}…»"))

(ROOT / "data" / "refs.json").write_text(json.dumps(all_refs, ensure_ascii=False, indent=1))
(ROOT / "data" / "findings_refs.json").write_text(json.dumps(findings, ensure_ascii=False, indent=1))
print("refs", len(all_refs), Counter(r["status"] for r in all_refs))
print(Counter(f["sub"] for f in findings))
