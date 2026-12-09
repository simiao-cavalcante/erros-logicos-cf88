#!/usr/bin/env bash
# Reproduz o levantamento a partir do HTML do Planalto.
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -f raw/cf88.htm ]; then
  mkdir -p raw
  curl -sSL --http1.1 -A "Mozilla/5.0" -o raw/cf88.htm \
    "https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm"
fi
python3 src/parse_cf.py        # HTML -> data/cf88.json (dispositivos vigentes)
python3 src/checks.py          # numeração e pontuação das listas
python3 src/refs.py            # remissões internas
python3 src/numerals.py        # numeral x extenso
python3 src/consolidate.py     # junta scripts + leitura verificada (data/sem_verified.json)
python3 src/build_report_data.py
python3 src/build_page.py
python3 src/gen_lean.py        # data/*.json -> lean/CF88/Dados.lean
if command -v lake >/dev/null; then (cd lean && lake build); else echo "lake ausente: instale o elan para conferir as provas"; fi
