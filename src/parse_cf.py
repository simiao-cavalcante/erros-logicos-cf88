"""Parse the Planalto compiled CF/88 HTML into a structured list of units (current text only).

Output: data/cf88.json — list of units:
  {id, parte: "CF"|"ADCT", art, tipo: caput|par|inc|ali|item, rotulo, texto, notas:[...], revogado: bool, seq}
"""
import json
import re
import sys
from pathlib import Path

from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "raw" / "cf88.htm"
OUT = ROOT / "data" / "cf88.json"

NOTE_RE = re.compile(
    r"\((?:Reda[çc][ãa]o dada|Inclu[íi]d[oa]|Revogad[oa]|Vide|Acrescentad[oa]|Renumerad[oa]|Regulamento|Promulga[çc][ãa]o|Produ[çc][ãa]o de efeito|Vig[êe]ncia|Express[ãa]o|Execu[çc][ãa]o suspensa|Suspens|Declarad|Retificad|Revigorad|Restabelecid|Transformad|Emenda|EC|Ver |Partes? mantid|Prorrogad|Par[áa]grafo [úu]nico renumerad|Numerad|Renumerad)[^()]*(?:\([^()]*\)[^()]*)*\)",
    re.I,
)

ART_RE = re.compile(r"^Art\.\s*(\d+(?:\.\d+)?)\s*(º|°|o)?\s*(-[A-Z]{1,2}(?![a-zà-úA-Z]))?\s*\.?\s*(.*)$", re.S)
PAR_RE = re.compile(r"^§\s*(\d+)\s*(º|°|o)?\s*(-[A-Z]{1,2}(?![a-zà-úA-Z]))?\s*\.?\s*(.*)$", re.S)
PU_RE = re.compile(r"^Par[áa]grafo\s+[úu]nico\s*[\.\-–:]?\s*(.*)$", re.S | re.I)
INC_RE = re.compile(r"^([IVXLC]+)(\s*-\s*[A-Z]{1,2})?(?:\s*[-–—]\s*|\s+(?=[a-záéíóúâêôãõç(]))(.*)$", re.S)
ALI_RE = re.compile(r"^([a-z])(\s*-\s*[A-Z]{1,2})?\s*\)\s*(.*)$", re.S)
ITEM_RE = re.compile(r"^(\d+)(\s*-\s*[A-Z]{1,2})?\s*[\)\.]\s*(.*)$", re.S)
ADCT_START = re.compile(r"ATO\s+DAS\s+DISPOSI[ÇC][ÕO]ES\s+CONSTITUCIONAIS\s+TRANSIT[ÓO]RIAS", re.I)


def clean(s: str) -> str:
    s = s.replace("\xa0", " ")
    s = re.sub(r"\s+", " ", s)
    return s.strip()


def norm_suffix(s):
    return re.sub(r"\s+", "", s).upper() if s else ""


def html_to_paras(html: str):
    import html as H
    LABEL = re.compile(r"^\s*(Art\.\s*\d+(?:\.\d+)?\s*(?:º|°|o)?(?:-[A-Z]{1,2}(?![a-zà-ú]))?\.?|§\s*\d+\s*(?:º|°|o)?(?:-[A-Z]{1,2}(?![a-zà-ú]))?\.?|Par[áa]grafo [úu]nico\.?|[IVXLC]+(?:\s*-\s*[A-Z]{1,2})?\s*[-–]|[a-z]\))", re.I)

    def keep_label(m):
        after = html[m.end(): m.end() + 2500]
        nxt = re.search(r"<p[\s>/<]|<strike", after, re.I)
        seg = after[: nxt.start()] if nxt else after
        if not re.search(r"Revogad", seg, re.I):
            return " "
        inner = H.unescape(re.sub(r"<[^<>]*>", " ", m.group(0))).replace("\xa0", " ")
        lm = LABEL.match(clean(inner))
        return (" " + lm.group(1) + " ") if lm else " "

    html = re.sub(r"<strike\b[^>]*>(?:\s|&nbsp;)*</strike\s*>", " ", html, flags=re.I)
    html = re.sub(r"<strike\b.*?</strike\s*>", keep_label, html, flags=re.S | re.I)
    html = re.sub(r"<(script|style)\b.*?</\1\s*>", " ", html, flags=re.S | re.I)
    html = re.sub(r"<!--.*?-->", " ", html, flags=re.S)
    # block boundaries (also malformed '<p<a')
    html = re.sub(r"<p(?=[\s>/<])|</p\s*>|<br\s*/?>|</?div\b|</?h\d\b|</?tr\b|</?td\b|</?center\b", "\x00<", html, flags=re.I)
    html = re.sub(r"<[^<>]*>", " ", html)
    html = html.replace("<", " ")
    html = H.unescape(html)
    # split blocks holding several units: a label right after a closing note parenthesis
    html = re.sub(r"(\((?:Revogad|Reda|Inclu)[^()]*\))\s+(?=(?:Art\.\s*\d|§\s*\d|Par[áa]grafo [úu]nico|[IVXLC]+\s*[-–(]|[a-z]\)\s))", "\\1\x00", html)
    return [c for c in (clean(x) for x in html.split("\x00")) if c]


def main():
    html = RAW.read_bytes().decode("cp1252", errors="replace")
    paras = html_to_paras(html)

    units = []
    parte = "CF"
    art = None
    ctx_par = None  # current paragraph label for incisos
    ctx_inc = None
    ctx_ali = None
    seq = 0

    def add(tipo, rotulo, texto, raw):
        nonlocal seq
        notas = [clean(m.group(0)) for m in NOTE_RE.finditer(raw)]
        body = clean(NOTE_RE.sub(" ", texto))
        revog = bool(re.fullmatch(r"\(?\s*(Revogad[oa]|Revogada?s?)\b.*", body, re.I)) or body == "" and any(
            n.lower().startswith("(revogad") for n in notas
        )
        if not revog and any(n.lower().startswith("(revogad") for n in notas) and len(body) < 3:
            revog = True
        seq += 1
        uid_parts = [parte, f"art{art}"]
        if tipo == "caput":
            uid_parts.append("caput")
        else:
            if ctx_par:
                uid_parts.append(ctx_par)
            if tipo in ("inc", "ali", "item") and ctx_inc:
                uid_parts.append(ctx_inc)
            if tipo in ("ali", "item") and ctx_ali and tipo == "item":
                uid_parts.append(ctx_ali)
        uid = ":".join(uid_parts)
        units.append(
            dict(
                id=uid,
                parte=parte,
                art=art,
                tipo=tipo,
                rotulo=rotulo,
                texto=body,
                notas=notas,
                revogado=revog,
                seq=seq,
            )
        )

    headers = []
    for raw in paras:
        if ADCT_START.search(raw) and len(raw) < 120 and parte == "CF" and art and int(re.match(r"\d+", art).group()) >= 240:
            parte = "ADCT"
            art = None
            headers.append((seq, raw))
            continue
        m = ART_RE.match(raw)
        if m:
            art = m.group(1).replace(".", "") + norm_suffix(m.group(3))
            ctx_par = ctx_inc = ctx_ali = None
            add("caput", "caput", m.group(4), raw)
            continue
        if art is None:
            headers.append((seq, raw))
            continue
        m = PAR_RE.match(raw)
        if m:
            ctx_par = "par" + m.group(1) + norm_suffix(m.group(3))
            ctx_inc = ctx_ali = None
            add("par", ctx_par, m.group(4), raw)
            continue
        m = PU_RE.match(raw)
        if m:
            ctx_par = "parunico"
            ctx_inc = ctx_ali = None
            add("par", ctx_par, m.group(1), raw)
            continue
        m = INC_RE.match(raw)
        if m:
            ctx_inc = "inc" + m.group(1) + norm_suffix(m.group(2))
            ctx_ali = None
            add("inc", ctx_inc, m.group(3), raw)
            continue
        m = ALI_RE.match(raw)
        if m:
            ctx_ali = "ali" + m.group(1) + norm_suffix(m.group(2))
            # alínea id
            units_len_before = len(units)
            add("ali", ctx_ali, m.group(3), raw)
            units[-1]["id"] += ":" + ctx_ali
            continue
        m = ITEM_RE.match(raw)
        if m and ctx_ali:
            add("item", "item" + m.group(1), m.group(3), raw)
            units[-1]["id"] += ":item" + m.group(1) + norm_suffix(m.group(2))
            continue
        # notes-only or punctuation fragment -> attach to previous unit
        stripped = clean(NOTE_RE.sub(" ", raw))
        if units and (re.fullmatch(r"[\W_]*|/p|[a-z]|-\s*;", stripped) or stripped == ""):
            prev = units[-1]
            prev["notas"] += [clean(m.group(0)) for m in NOTE_RE.finditer(raw)]
            if any(n.lower().startswith("(revogad") for n in prev["notas"]) and len(prev["texto"].strip(" .;:-")) == 0:
                prev["revogado"] = True
            continue
        # headings (TÍTULO, CAPÍTULO, SEÇÃO, "Da/Do/Das/Dos ...") or orphan text
        if re.match(r"^(T[ÍI]TULO|CAP[ÍI]TULO|SE[ÇC][ÃA]O|SUBSE[ÇC][ÃA]O|Se[çc][ãa]o|Subse[çc][ãa]o|Cap[íi]tulo|D[oa]s?\s|Disposi[çc])", raw) and len(stripped) < 160 and not stripped.endswith((";", ":")):
            headers.append((seq, raw))
            continue
        if raw.isupper():
            headers.append((seq, raw))
            continue
        units.append(dict(id=f"{parte}:art{art}:orfao{seq}", parte=parte, art=art, tipo="orfao", rotulo="", texto=raw, notas=[], revogado=False, seq=seq + 0.5))

    # fix ids for incisos of caput: id built includes ctx_par only if set; incisos belong to caput when ctx_par None
    # drop artifacts: label left outside <strike> with its text struck out
    units = [u for u in units if u["tipo"] == "orfao" or u["texto"].strip(" .;:-") or u["notas"] or u["revogado"]]
    # duplicate ids where one copy is a revoked stub (old struck label + later '(revogado)' line): keep one
    from collections import defaultdict as _dd
    groups = _dd(list)
    for i, u in enumerate(units):
        groups[u["id"]].append(i)
    drop = set()
    for uid, idx in groups.items():
        if len(idx) > 1 and all(units[i]["revogado"] or not units[i]["texto"].strip(" .;:-") for i in idx):
            keep = idx[-1]
            for i in idx:
                if i != keep:
                    units[keep]["notas"] = units[i]["notas"] + units[keep]["notas"]
                    drop.add(i)
    units = [u for i, u in enumerate(units) if i not in drop]
    # revoked stub of a superseded old version that the HTML leaves outside <strike> and the parser
    # hangs on the last open unit: an inciso/alínea with no text, whose sibling list has no first item
    # (e.g. the "III" of the old parágrafo único of art. 115, revoked by EC 24/1999, attached to art. 114 § 3º)
    sib = _dd(list)
    for u in units:
        if u["tipo"] in ("inc", "ali"):
            sib[u["id"].rsplit(":", 1)[0]].append(u)
    first = {"inc": "incI", "ali": "alia"}
    stray = {id(u) for l in sib.values() if not any(x["rotulo"] == first[x["tipo"]] for x in l)
             for u in l if u["revogado"] and not u["texto"].strip(" .;:-")}
    units = [u for u in units if id(u) not in stray]
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(units, ensure_ascii=False, indent=1), encoding="utf-8")
    (ROOT / "data" / "headers.json").write_text(json.dumps(headers, ensure_ascii=False, indent=1), encoding="utf-8")
    from collections import Counter

    print("units", len(units), Counter(u["tipo"] for u in units), Counter(u["parte"] for u in units))


if __name__ == "__main__":
    main()
