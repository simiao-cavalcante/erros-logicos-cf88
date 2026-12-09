"""Gera lean/CF88/Dados.lean a partir de data/cf88.json e data/refs.json.

Codificação (pensada para o kernel do Lean reduzir rápido, com aritmética de Nat acelerada):
  - cada dispositivo recebe um índice 0..N-1 (ordem do texto);
  - `mascaraVigente` é um Nat cujo bit i vale 1 se o dispositivo i está vigente;
  - remissões: pares (origem, alvo?) — alvo = none quando o rótulo citado não existe na árvore;
  - numeração: cada grupo de irmãos (artigos de uma parte, §§ de um artigo, incisos ou alíneas
    de um mesmo pai) vira uma lista de rótulos (base, sufixo), sufixo 0 = sem letra, 1 = -A, 2 = -B…;
  - numerais: pares (valor escrito em algarismos, valor por extenso) como listas de palavras.
"""
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = ROOT / "data"
units = [u for u in json.loads((D / "cf88.json").read_text()) if u["tipo"] != "orfao"]
# índices únicos (ids repetidos, se houver, ficam com o primeiro)
idx = {}
for u in units:
    idx.setdefault(u["id"], len(idx))
order = sorted(idx, key=idx.get)
byid = {u["id"]: u for u in units}


def revog(u):
    return u["revogado"] or bool(re.match(r"^\(?\s*revogad", u["texto"], re.I))


mask = 0
for uid, i in idx.items():
    if not revog(byid[uid]):
        mask |= 1 << i

refs = json.loads((D / "refs.json").read_text())
rem = []
for r in refs:
    o = idx.get(r["src"])
    a = idx.get(r["alvo"])
    if o is None:
        continue
    rem.append((o, a, r["status"], r["src"], r["alvo"]))


# ---- numeração ----
ROMAN = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}


def roman(s):
    t = 0
    for k, c in enumerate(s):
        v = ROMAN[c]
        t += -v if k + 1 < len(s) and ROMAN[s[k + 1]] > v else v
    return t


def label(lbl, kind):
    m = re.match(r"([A-Za-z0-9]+?)(?:-([A-Z]{1,2}))?$", lbl)
    base, suf = m.group(1), m.group(2) or ""
    s = 0
    for ch in suf:
        s = s * 26 + (ord(ch) - 64)
    if kind == "inc":
        b = roman(base)
    elif kind == "ali":
        b = ord(base) - 96
    else:
        b = int(base)
    return (b, s)


groups = []  # (descricao, kind, [(b,s)])
for parte in ("CF", "ADCT"):
    arts = [label(byid[u]["art"], "art") for u in order if byid[u]["parte"] == parte and byid[u]["tipo"] == "caput"]
    groups.append((f"artigos {parte}", "art", arts))
kids = defaultdict(list)
for uid in order:
    u = byid[uid]
    if u["tipo"] == "caput":
        continue
    if u["tipo"] == "par":
        if u["rotulo"] == "parunico":
            continue
        kids[(f'{u["parte"]}:art{u["art"]}', "par")].append(label(u["rotulo"][3:], "par"))
    elif u["tipo"] in ("inc", "ali"):
        kids[(uid.rsplit(":", 1)[0], u["tipo"])].append(label(u["rotulo"][3:], u["tipo"]))
for (pid, kind), l in kids.items():
    groups.append((pid, kind, l))

# ---- numerais ----
nums = []
PAIR = re.compile(r"(?<![\w.,/])(\d{1,3}(?:\.\d{3})*)\s*\(\s*([a-záéíóúâêôãõçü\s]+?)\s*\)", re.I)
UN = {"um", "uma", "dois", "duas", "três", "quatro", "cinco", "seis", "sete", "oito", "nove", "dez", "onze", "doze", "treze",
      "quatorze", "catorze", "quinze", "dezesseis", "dezessete", "dezoito", "dezenove", "vinte", "trinta", "quarenta",
      "cinquenta", "cinqüenta", "sessenta", "setenta", "oitenta", "noventa", "cem", "cento", "duzentos", "duzentas",
      "trezentos", "trezentas", "quatrocentos", "quinhentos", "seiscentos", "setecentos", "oitocentos", "novecentos",
      "mil", "milhão", "milhões", "bilhão", "bilhões", "e"}
for u in units:
    if revog(u):
        continue
    for m in PAIR.finditer(u["texto"]):
        ws = m.group(2).lower().split()
        if ws and all(w in UN for w in ws):
            nums.append((int(m.group(1).replace(".", "")), ws, u["id"]))


def lstr(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


out = []
w = out.append
w("/-  ARQUIVO GERADO por src/gen_lean.py a partir do texto compilado da CF/88 (Planalto, 9/12/2026).")
w("    Não edite à mão. -/")
w("namespace CF88.Dados\n")
w(f"/-- Número de dispositivos (artigos, parágrafos, incisos, alíneas), vigentes ou revogados. -/")
w(f"def totalDispositivos : Nat := {len(idx)}\n")
w("/-- Rótulo de cada dispositivo, pelo índice (só para leitura humana; as provas não dependem dele). -/")
w("def rotulos : Array String := #[")
w(",\n".join("  " + lstr(x) for x in order))
w("]\n")
w("/-- Bit i = 1 sse o dispositivo i está vigente. -/")
w(f"def mascaraVigente : Nat := {mask}\n")
w("/-- Remissão interna: dispositivo de origem e alvo (none = rótulo citado inexistente na árvore). -/")
w("structure Remissao where\n  origem : Nat\n  alvo : Option Nat\n  citado : String\nderiving Repr\n")
for nome, sts in (("remissoesValidas", ("ok",)), ("remissoesARevogado", ("revogado",)), ("remissoesAInexistente", ("inexistente_sub", "inexistente_art"))):
    sel = [r for r in rem if r[2] in sts]
    w(f"/-- {len(sel)} remissões ({', '.join(sts)}). -/")
    w(f"def {nome} : List Remissao := [")
    w("\n".join(f"  {',' if k else ' '} ⟨{o}, {'some ' + str(a) if a is not None else 'none'}, {lstr(t)}⟩  -- {s}" for k, (o, a, _, s, t) in enumerate(sel)))
    w("]\n")
w("/-- Rótulo de numeração: (base, sufixo). Sufixo 0 = sem letra; 1 = -A; 2 = -B … -/")
w("abbrev Rotulo := Nat × Nat\n")
w("inductive Nivel | artigo | paragrafo | inciso | alinea\nderiving Repr, DecidableEq\n")
KIND = {"art": "Nivel.artigo", "par": "Nivel.paragrafo", "inc": "Nivel.inciso", "ali": "Nivel.alinea"}
w(f"/-- {len(groups)} grupos de dispositivos irmãos, na ordem do texto. -/")
w("def grupos : List (Nivel × List Rotulo) := [")
w("\n".join(f"  {',' if j else ' '} ({KIND[k]}, [{', '.join(f'({b}, {s})' for b, s in l)}])  -- {d}" for j, (d, k, l) in enumerate(groups)))
w("]\n")
w(f"/-- {len(nums)} pares (algarismos, extenso). -/")
w("def numerais : List (Nat × List String) := [")
w("\n".join(f"  {',' if j else ' '} ({n}, [{', '.join(lstr(x) for x in ws)}])  -- {uid}" for j, (n, ws, uid) in enumerate(nums)))
w("]\n")
NOMES = {"cf144_I": "CF:art144:incI", "cf144_III": "CF:art144:incIII", "cf144_VI": "CF:art144:incVI",
         "cf144_VII": "CF:art144:incVII", "cf144A_par5": "CF:art144-A:par5",
         "adct107": "ADCT:art107:caput", "adct107A_par6": "ADCT:art107-A:par6", "adct121_parunico": "ADCT:art121:parunico"}
NOMES_I = {f"i_{k}" for k in NOMES}
w("/-- Índices de dispositivos citados nos teoremas de exemplo (conferidos contra `rotulos` nas provas). -/")
for k, v in NOMES.items():
    w(f"def i_{k} : Nat := {idx[v]}  -- {v}")
w("")

# ---- textos de apoio aos erros graves, como listas de palavras (minúsculas) ----
TOK = re.compile(r"[a-zà-úç0-9º]+(?:-[a-z0-9]+)?", re.I)


def palavras(uid):
    return [x.lower() for x in TOK.findall(byid[uid]["texto"])]


TEXTOS = {
    "cf144_8A": "CF:art144:par8-A", "cf144_8A_I": "CF:art144:par8-A:incI", "cf144_8A_II": "CF:art144:par8-A:incII",
    "cf144_8A_II_a": "CF:art144:par8-A:incII:alia", "cf144_8A_II_b": "CF:art144:par8-A:incII:alib",
    "cf144_8A_II_c": "CF:art144:par8-A:incII:alic", "cf144_8A_II_d": "CF:art144:par8-A:incII:alid",
    "cf144_8A_III": "CF:art144:par8-A:incIII",
    "adct115": "ADCT:art115:caput", "adct116": "ADCT:art116:caput", "adct116A": "ADCT:art116-A:caput",
    "adct117": "ADCT:art117:caput", "adct123": "ADCT:art123:caput",
    "cf159_I_a": "CF:art159:incI:alia", "cf159_I_b": "CF:art159:incI:alib", "cf135": "CF:art135:caput",
}
w("/-! ## Textos de apoio aos erros graves (palavras em minúsculas, na ordem do texto) -/")
for k, v in TEXTOS.items():
    w(f"/-- {v} -/")
    w(f"def p_{k} : List String := [{', '.join(lstr(x) for x in palavras(v))}]")
    if f"i_{k}" not in NOMES_I:
        w(f"def i_{k} : Nat := {idx[v]}")
w("")
# ADCT 123: todos os dispositivos do artigo
art123 = [u for u in order if u.startswith("ADCT:art123:")]
w(f"/-- Dispositivos do art. 123 do ADCT: {art123}. -/")
w(f"def dispositivosADCT123 : List Nat := [{', '.join(str(idx[u]) for u in art123)}]")
w("")
# Capítulo IV do Título IV: títulos das Seções. No HTML, os títulos antigos estão riscados (line-through)
H = json.loads((D / "headers.json").read_text())
st = next(k for k, (_, t) in enumerate(H) if t.upper() == "DAS FUNÇÕES ESSENCIAIS À JUSTIÇA")
en = next(k for k in range(st + 1, len(H)) if H[k][1].upper().startswith(("TÍTULO", "CAPÍTULO")))
sec, cur = {}, None
for _, t in H[st + 1:en]:
    m = re.match(r"Seção ([IVX]+)$", t, re.I)
    if m:
        cur = roman(m.group(1).upper())
        continue
    sec.setdefault(cur, []).append(t)
html = (ROOT / "raw" / "cf88.htm").read_bytes().decode("cp1252")
riscado = {re.sub(r"\s+", " ", x).strip().upper() for x in re.findall(r"line-through[^>]*>\s*([^<]+)<", html)}
atual, velhos_de = {}, {}
for n, ts in sec.items():
    *velhos, novo = ts
    assert novo.upper() not in riscado, novo
    for v in velhos:
        assert v.upper() in riscado, v  # o título antigo aparece riscado no HTML
    atual[n] = novo
    velhos_de[n] = velhos


def nota_apos(titulo):
    """EC indicada na nota '(Redação dada pela Emenda Constitucional nº N, de AAAA)' logo após o título vigente."""
    txt = re.sub(r"<[^>]+>", " ", html)
    txt = re.sub(r"\s+", " ", txt)
    m = re.search(re.escape(titulo) + r" \(Redação dada pela Emenda Constitucional nº (\d+), de (\d{4})\)", txt, re.I)
    return (int(m.group(1)), int(m.group(2))) if m else None


# Retrato de 1998 (EC 19, que deu ao art. 135 a redação atual): vale o título vigente quando ele é de 1998
# ou anterior; quando é posterior, vale o último título riscado.
em1998 = {}
for n in sorted(atual):
    ec = nota_apos(atual[n])
    if ec is None or ec[1] <= 1998:
        em1998[n] = atual[n]
    elif velhos_de[n]:
        em1998[n] = velhos_de[n][-1]
assert nota_apos(atual[2]) == (19, 1998) and nota_apos(atual[3]) == (80, 2014) and nota_apos(atual[4]) == (80, 2014)


def tw(t):
    return "[" + ", ".join(lstr(x.lower()) for x in TOK.findall(t)) + "]"


w("/-- Títulos vigentes das Seções do Capítulo IV do Título IV (Das Funções Essenciais à Justiça). -/")
w("def secoesFuncoesEssenciais : List (Nat × List String) := [" + ", ".join(f"({n}, {tw(t)})" for n, t in sorted(atual.items())) + "]")
w("/-- Títulos em 1998, quando a EC 19 deu ao art. 135 a redação atual. O da Seção II é da própria EC 19;")
w("    o da Seção III foi trocado pela EC 80/2014 e aparece riscado no HTML do Planalto. A Seção IV não existia. -/")
w("def secoesFuncoesEssenciais1998 : List (Nat × List String) := [" + ", ".join(f"({n}, {tw(t)})" for n, t in sorted(em1998.items())) + "]")
w("")
w(f"/-- Contagens de referência, calculadas pelo pipeline em Python, para o Lean reconferir. -/")
w(f"def esperadoVigentes : Nat := {bin(mask).count('1')}")
w("")
w("end CF88.Dados")
LD = ROOT / "lean" / "CF88"
LD.mkdir(parents=True, exist_ok=True)
(LD / "Dados.lean").write_text("\n".join(out), encoding="utf-8")
print("dispositivos", len(idx), "remissões", len(rem), "grupos", len(groups), "numerais", len(nums))
