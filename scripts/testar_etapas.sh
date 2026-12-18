#!/usr/bin/env bash
# ==========================================================================
# (manutencao) numa copia limpa do repositorio (so o que o git acompanha),
# as etapas da trilha que dependem do SEU trabalho reprovam quando nada foi
# feito. A etapa 1 (instalar a Jornada na maquina) nao entra: e pre-requisito
# da maquina do aluno, nao trabalho dentro do repositorio.
# ==========================================================================
set -uo pipefail
raiz=$(cd "$(dirname "$0")/.." && pwd)
t=$(mktemp -d)
(cd "$raiz" && git archive HEAD | tar -x -C "$t")
cd "$t" || exit 1
git init -q && git add -A && git -c user.name=t -c user.email=t@t commit -qm copia
falhas=0
for e in 2 3 4 5; do
  if bash scripts/conferir.sh "$e" >/dev/null 2>&1; then
    echo "  X etapa $e passou sem nada feito"; falhas=$((falhas + 1))
  else
    echo "  OK etapa $e reprova sem nada feito"
  fi
done
cd /; rm -rf "$t"
echo
if [ "$falhas" -gt 0 ]; then echo "X $falhas etapa(s) nao reprovam sem trabalho."; exit 1; fi
echo "OK as etapas reprovam sem nada feito."
