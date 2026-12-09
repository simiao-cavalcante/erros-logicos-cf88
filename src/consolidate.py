"""Merge mechanical, reference, numeral and (verified) semantic findings into data/achados.json
with EC provenance for each unit."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = ROOT / "data"
units = {u["id"]: u for u in json.loads((D / "cf88.json").read_text())}


def ec_of(uid):
    u = units.get(uid)
    if not u:
        return None
    for n in reversed(u["notas"]):
        m = re.search(r"(Reda|Inclu|Acresc)[^()]*?Emenda Constitucional( de Revisão)? n\s*º\s*(\d+)", n)
        if m:
            return ("ECR " if m.group(2) else "EC ") + m.group(3)
    return "texto original (1988)"


out = []
for f in ["findings_mech.json", "findings_refs.json", "findings_num.json"]:
    p = D / f
    if p.exists():
        for x in json.loads(p.read_text()):
            x["origem_redacao"] = ec_of(x["id"])
            x["metodo"] = "script"
            out.append(x)
sem = D / "sem_verified.json"
if sem.exists():
    for x in json.loads(sem.read_text()):
        x["metodo"] = "leitura + segunda leitura"
        out.append(x)
(D / "achados.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
from collections import Counter

print(len(out), Counter((x["classe"], x["sub"]) for x in out))
