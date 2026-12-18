#!/usr/bin/env bash
# ==========================================================================
# (manutencao) sentinela leve desta disciplina (sem Docker, sem compose):
#  - liga.versao declara a FAMILIA de imagens (e nao "latest");
#  - nada no Makefile nem no workflow aponta para uma imagem ":lat""est";
#  - a conferencia opcional usa a imagem liga-linux da familia fixada;
#  - os links de arquivo .md citados no README existem.
# Python puro nao e preciso: roda em qualquer liga-* e na maquina do aluno.
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
falhas=0
fal() { echo "  X $*"; falhas=$((falhas + 1)); }
ok()  { echo "  OK $*"; }

fam=$(sed -n 's/^FAMILIA=//p' liga.versao 2>/dev/null | tr -d ' ')
if [ -z "$fam" ]; then fal "liga.versao sem FAMILIA="
elif [ "$fam" = "latest" ]; then fal "FAMILIA nao pode ser latest"
else ok "liga.versao fixa a familia $fam"; fi

marca=":lat""est"
if grep -rnI "$marca" Makefile .github 2>/dev/null; then
  fal "ha referencia a uma imagem $marca"
else ok "nenhuma imagem $marca no Makefile nem no workflow"; fi

if grep -qF 'ghcr.io/sudoers-ai/liga-linux:$(FAMILIA)' Makefile; then
  ok "a conferencia opcional usa liga-linux da familia"
else fal "o Makefile nao aponta para liga-linux da familia"; fi

while read -r m; do
  m=${m#*](}; m=${m%)}; m=${m#./}
  [ -z "$m" ] && continue
  [ -f "$m" ] || fal "link quebrado no README: $m"
done < <(grep -oE '\]\([^)]+\.md\)' README.md)
[ "$falhas" -eq 0 ] && ok "os links .md do README existem"

echo
if [ "$falhas" -gt 0 ]; then echo "X $falhas problema(s) na documentacao."; exit 1; fi
echo "OK documentacao conferida."
