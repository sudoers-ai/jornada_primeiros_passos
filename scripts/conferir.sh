#!/usr/bin/env bash
# make conferir e=N - "fiz certo?" Olha o que esta na sua pasta; nao muda nada.
cd "$(dirname "$0")/.." && . scripts/comum.sh
e="${1:-}"; FALHAS=""
passou() { echo -e "  ${V}✅${F} $*"; }
falhou() { echo -e "  ${R}❌${F} $*"; [ -n "$FALHAS" ] || FALHAS="$*"; }
case "$e" in
  1) titulo="A Jornada e o terminal"; seguinte="trilha/02_git/README.md"
     [ -f saida/verificar.ok ] && passou "make verificar rodou até o fim" || falhou "falta rodar make verificar (ele grava saida/verificar.ok)" ;;
  2) titulo="Git: o repositório é do curso, o trabalho é seu"; seguinte="trilha/03_comandos/README.md"
     if [ -s meu/apresentacao.md ]; then passou "meu/apresentacao.md existe"; else falhou "falta o arquivo meu/apresentacao.md, com a sua apresentação"; fi
     if [ -s meu/apresentacao.md ] && git check-ignore -q meu/apresentacao.md; then passou "o git ignora a pasta meu/ (o que é seu fica fora do curso)"; fi
     mudados=$(git status --porcelain --untracked-files=no | wc -l | tr -d ' ')
     [ "$mudados" = 0 ] && passou "nenhum arquivo do curso modificado" \
       || falhou "$mudados arquivo(s) do curso modificado(s): veja com git status e devolva com git restore <arquivo>" ;;
  3) titulo="Comandos com campos"; seguinte="o README principal: os chamados do dia a dia"
     nome=$(nome_da_saudacao); r=$?
     if [ $r = 1 ]; then falhou "falta o arquivo saida/saudacao.txt: rode make saudacao nome=SeuNome"
     elif [ $r = 2 ]; then falhou "saida/saudacao.txt foi editado na mão: gere de novo com make saudacao nome=SeuNome"
     elif [ -z "$nome" ] || [ "$nome" = "Fulano de Tal" ]; then falhou "a saudação está sem o seu nome: rode make saudacao nome=SeuNome"
     else passou "saida/saudacao.txt saiu do make saudacao, com o nome $nome"; fi ;;
  *) echo "uso: make conferir e=N   (N é a etapa, de 1 a 3)   ou   make conferir c=j1   (um chamado)"; exit 2 ;;
esac
echo
if [ -n "$FALHAS" ]; then echo -e "${R}❌ Etapa $e ainda não: $FALHAS${F}"; exit 1; fi
echo -e "${V}✅ Etapa $e conferida ($titulo).${F} Siga para: $seguinte"
