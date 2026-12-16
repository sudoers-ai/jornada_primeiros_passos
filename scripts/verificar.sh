#!/usr/bin/env bash
# make verificar - o terreno: git, make e bash. Grava saida/verificar.ok.
cd "$(dirname "$0")/.." && . scripts/comum.sh
falta=0
mostra() { if [ -n "$2" ]; then echo -e "  ${V}✅${F} $1: $2"; else echo -e "  ${R}❌${F} $1 não encontrado"; falta=1; fi; }
echo; echo -e "  ${N}Conferindo o terreno${F}"
mostra git  "$(git --version 2>/dev/null | sed 's/git version //')"
mostra make "$(make --version 2>/dev/null | sed -n 1p)"
mostra bash "${BASH_VERSION%%(*}"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then echo -e "  ${V}✅${F} esta pasta é um repositório git"
else echo -e "  ${R}❌${F} esta pasta não é um repositório git: baixe com git clone (veja o README)"; falta=1; fi
if command -v docker >/dev/null 2>&1; then echo -e "  ${C}ℹ️  Docker: $(docker --version 2>/dev/null | cut -d, -f1) (esta disciplina não usa; as próximas, sim)${F}"
else echo -e "  ${C}ℹ️  Docker não encontrado: esta disciplina não usa, mas as próximas vão precisar (veja o README)${F}"; fi
echo
if [ "$falta" = 1 ]; then echo -e "${R}❌ Falta alguma coisa acima. Veja os pré-requisitos no README.${F}"; exit 1; fi
mkdir -p saida && { git --version; make --version 2>/dev/null | sed -n 1p; date; } > saida/verificar.ok
echo -e "${V}✅ Terreno pronto.${F} Continue o roteiro da etapa 1."
