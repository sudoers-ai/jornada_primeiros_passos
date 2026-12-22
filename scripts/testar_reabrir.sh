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
abre()  { bash scripts/cenario.sh abrir "$1" > "$T/saida.log" 2>&1; }
confere() { bash scripts/cenario.sh conferir "$1" >/dev/null 2>&1; }
diz()   { grep -qF "$1" "$T/saida.log"; }
limpo() { [ -z "$(git status --porcelain -- . ':!saida.log' ':!original')" ]; }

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

cabeca() { git --git-dir="$1/.git" rev-parse HEAD 2>/dev/null; }
for r in p1_agenda p2_site p3_texto s1_config s2_calc s3_relatorio; do
  c=${r%%_*}; d=chamados/$r
  echo "  $c: o repositório de treino"
  rm -rf chamados .cenarios; abre $c; abre $c
  certo "sem mudança, abrir de novo não guarda nada" test ! -e $d.anterior
  echo "um" > $d/meu.txt; git -C $d add meu.txt; git -C $d commit -qm "meu commit"; um=$(cabeca $d)
  abre 0
  certo "desfazer deixa o repositório como está" test "$(cabeca $d)" = "$um"
  abre $c
  certo "abrir de novo guarda os commits e diz onde" eval '[ "$(cabeca $d.anterior)" = "$um" ] && diz "ficou em $d.anterior"'
  certo "o repositório recomeça do zero" test ! -e $d/meu.txt
  certo "a cópia não aparece em «Onde fica»" nao diz "$(pwd)/$d.anterior"
  echo "dois" > $d/solto.txt; abre $c
  certo "arquivo sem commit também é guardado, e a primeira cópia não muda" \
    eval '[ -f $d.anterior2/solto.txt ] && [ "$(cabeca $d.anterior)" = "$um" ]'
  certo "a conferência não olha as cópias" nao confere $c
  certo "o git do curso não vê as cópias" limpo
done

echo "  mudanças que não são arquivo nem commit no ramo atual"
rm -rf chamados .cenarios; d=chamados/p3_texto
abre p3; git -C $d branch meu-ramo; abre p3
certo "um ramo novo é guardado" git --git-dir=$d.anterior/.git show-ref -q --verify refs/heads/meu-ramo
git -C $d commit -q --allow-empty -m perdido; git -C $d reset -q --hard HEAD~1; abre p3
certo "um commit desfeito com reset é guardado" test -d $d.anterior2

echo "  outra pasta do aluno ao lado do repositório"
rm -rf chamados .cenarios; abre p1; d=chamados/p1_agenda
cp -R $d "$d copia"; cp -R $d ${d}_2
abre p1
certo "abre de novo" diz "Chamado p1 aberto"
certo "sem mudança no repositório, não guarda nada" test ! -e $d.anterior
certo "«Onde fica» mostra só o repositório e a resposta" test "$(grep -c "^     $(pwd)/chamados/" "$T/saida.log")" = 2
echo "meu" > $d/meu.txt; echo "meu" > "$d copia/meu.txt"; abre p1
certo "com mudança, guarda o repositório" test -f $d.anterior/meu.txt
certo "a outra pasta fica como estava" test -f "$d copia/meu.txt"

echo "  a cópia falha"
printf '#!/bin/sh\nexit 1\n' > "$T/cp"; chmod +x "$T/cp"
rm -rf chamados .cenarios; abre p2; d=chamados/p2_site; echo "meu" > $d/meu.txt
PATH="$T:$PATH" abre p2
certo "nada é apagado, e a saída diz isso" eval '[ -f $d/meu.txt ] && diz "Nada foi apagado"'
rm -f "$T/cp"

echo "  j3: as anotações que o aluno mudou"
rm -rf chamados .cenarios; echo "minhas, de antes" > anotacoes.txt; abre j3
certo "um arquivo dele com o mesmo nome é guardado" grep -qx "minhas, de antes" chamados/j3.anterior.txt
echo "mais uma" >> anotacoes.txt; abre 0
certo "desfazer guarda o que ele escreveu" grep -qx "mais uma" chamados/j3.anterior2.txt
abre j3; abre j3; abre 0
certo "sem mudança, não guarda nada" test ! -e chamados/j3.anterior3.txt

echo "  j2: a saudação feita com o chamado aberto"
bash scripts/saudacao.sh "Ana Teste" >/dev/null; abre j2
bash scripts/saudacao.sh "Caio Teste" >/dev/null; abre 0
certo "desfazer guarda a nova e devolve a de antes" eval 'grep -q Caio chamados/j2.anterior.txt && grep -q Ana saida/saudacao.txt'

echo
if [ "$falhas" -gt 0 ]; then echo "❌ $falhas problema(s) ao abrir de novo."; exit 1; fi
echo "✅ abrir de novo testado."
