#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if ! command -v latexmk >/dev/null && [[ -d /Library/TeX/texbin ]]; then
  export PATH="/Library/TeX/texbin:$PATH"
fi
latexmk -pdf -outdir=build -pdflatex='pdflatex -no-shell-escape %O %S' \
  -interaction=nonstopmode -halt-on-error -file-line-error main.tex
