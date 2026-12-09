"""Check 'N (por extenso)' pairs: numeral and words must agree. Output: data/findings_num.json"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
units = [u for u in json.loads((ROOT / "data" / "cf88.json").read_text()) if u["tipo"] != "orfao" and not u["revogado"]]

UN = {"zero": 0, "um": 1, "uma": 1, "dois": 2, "duas": 2, "três": 3, "quatro": 4, "cinco": 5, "seis": 6, "sete": 7, "oito": 8, "nove": 9,
      "dez": 10, "onze": 11, "doze": 12, "treze": 13, "quatorze": 14, "catorze": 14, "quinze": 15, "dezesseis": 16, "dezessete": 17,
      "dezoito": 18, "dezenove": 19, "vinte": 20, "trinta": 30, "quarenta": 40, "cinquenta": 50, "cinqüenta": 50, "sessenta": 60,
      "setenta": 70, "oitenta": 80, "noventa": 90, "cem": 100, "cento": 100, "duzentos": 200, "duzentas": 200, "trezentos": 300,
      "trezentas": 300, "quatrocentos": 400, "quatrocentas": 400, "quinhentos": 500, "quinhentas": 500, "seiscentos": 600,
      "seiscentas": 600, "setecentos": 700, "setecentas": 700, "oitocentos": 800, "oitocentas": 800, "novecentos": 900, "novecentas": 900}
MULT = {"mil": 1000, "milhão": 10**6, "milhões": 10**6, "bilhão": 10**9, "bilhões": 10**9, "trilhão": 10**12, "trilhões": 10**12}


def words_to_num(s):
    s = s.lower().replace(",", " ").replace("-", " ")
    total, cur = 0, 0
    toks = s.split()
    seen = False
    for w in toks:
        if w == "e":
            continue
        if w in UN:
            cur += UN[w]
            seen = True
        elif w in MULT:
            cur = (cur or 1) * MULT[w]
            if MULT[w] > 1000:
                total += cur
                cur = 0
            else:
                total += cur
                cur = 0
            seen = True
        else:
            return None
    return total + cur if seen else None


def parse_fraction_words(s):
    """'sete inteiros e dois décimos' -> 7.2 ; 'dois décimos' -> 0.2 ; 'um inteiro e cinco décimos'"""
    s = s.lower()
    m = re.fullmatch(r"(.+?)\s+inteiros?(?:\s+e\s+(.+?)\s+(décimos?|centésimos?|milésimos?))?", s)
    if m:
        ip = words_to_num(m.group(1))
        if ip is None:
            return None
        if m.group(2):
            fp = words_to_num(m.group(2))
            if fp is None:
                return None
            div = {"d": 10, "c": 100, "m": 1000}[m.group(3)[0]]
            return ip + fp / div
        return float(ip)
    m = re.fullmatch(r"(.+?)\s+(décimos?|centésimos?|milésimos?)", s)
    if m:
        fp = words_to_num(m.group(1))
        if fp is None:
            return None
        return fp / {"d": 10, "c": 100, "m": 1000}[m.group(2)[0]]
    v = words_to_num(s)
    return None if v is None else float(v)


PAIR = re.compile(r"(?<![\w.,/])(\d{1,3}(?:\.\d{3})*(?:,\d+)?)\s*(%|‰)?\s*\(\s*([a-záéíóúâêôãõçü\s,\-]+?)\s*(por cento|por mil)?\s*\)", re.I)
findings = []
checked = 0
for u in units:
    for m in PAIR.finditer(u["texto"]):
        num_s, pct, words, pc2 = m.groups()
        val = float(num_s.replace(".", "").replace(",", "."))
        w = words.strip()
        wv = parse_fraction_words(w)
        if wv is None:
            continue
        checked += 1
        if abs(wv - val) > 1e-9:
            findings.append(dict(classe="valores", sub="numeral_extenso", id=u["id"], msg=f"Numeral {m.group(0)!r}: {num_s} ≠ {w} ({wv:g})"))
        if bool(pct) != bool(pc2):
            findings.append(dict(classe="valores", sub="percentual_inconsistente", id=u["id"], msg=f"Percentual só em uma das formas: {m.group(0)!r}"))
(ROOT / "data" / "findings_num.json").write_text(json.dumps(findings, ensure_ascii=False, indent=1))
print("pairs checked", checked, "findings", len(findings))
for f in findings:
    print(f["id"], "|", f["msg"])
