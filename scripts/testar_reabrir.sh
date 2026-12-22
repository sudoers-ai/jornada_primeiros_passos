#!/usr/bin/env bash
# ==========================================================================
# (manutencao) abrir um chamado de novo nao perde o que e do aluno:
#
#   make testar-reabrir
#
# Roda numa copia da pasta (so o que o git acompanha): o seu trabalho nao e tocado.
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
git ls-files -z | tar --null -T - -cf - | tar -x -C "$T"
cd "$T" || exit 1
git init -q && git add -A && git -c user.name=t -c user.email=t@t.invalid commit -qm copia
falhas=0
certo() { if "${@:2}"; then echo "  ✅ $1"; else echo "  ❌ $1"; falhas=$((falhas + 1)); fi; }
nao()   { ! "$@"; }
abre()  { bash scripts/cenario.sh abrir "$1" >/dev/null 2>&1; }

echo "  j2: a saudação do aluno"
bash scripts/saudacao.sh "Ana Teste" >/dev/null; cp saida/saudacao.txt original
abre j2; abre 0
certo "abrir e desfazer devolve a saudação" cmp -s original saida/saudacao.txt
abre j2; abre j2; abre j2; abre 0
certo "abrir várias vezes e desfazer devolve a saudação" cmp -s original saida/saudacao.txt
bash scripts/saudacao.sh "Bia Teste" >/dev/null; cp saida/saudacao.txt original
abre j2; abre j2; abre 0
certo "a saudação nova, feita depois, também volta" cmp -s original saida/saudacao.txt
rm -f saida/saudacao.txt; abre j2; abre j2; abre 0
certo "sem saudação antes: não sobra a do problema" test ! -e saida/saudacao.txt

for c in p1 s2; do
  echo "  $c: o arquivo de resposta"
  abre $c; echo "minha resposta" >> chamados/$c.txt; cp chamados/$c.txt original
  abre $c
  certo "abrir de novo guarda a resposta" cmp -s original chamados/$c.anterior.txt
  abre $c
  certo "abrir mais uma vez não apaga a resposta guardada" cmp -s original chamados/$c.anterior.txt
done

echo
if [ "$falhas" -gt 0 ]; then echo "❌ $falhas problema(s) ao abrir de novo."; exit 1; fi
echo "✅ abrir de novo testado."
