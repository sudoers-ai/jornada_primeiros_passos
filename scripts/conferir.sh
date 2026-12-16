#!/usr/bin/env bash
# make conferir e=N - "fiz certo?" Olha o que esta na sua pasta; nao muda nada.
cd "$(dirname "$0")/.." && . scripts/comum.sh
e="${1:-}"; FALHAS=""
passou() { echo -e "  ${V}✅${F} $*"; }
falhou() { echo -e "  ${R}❌${F} $*"; [ -n "$FALHAS" ] || FALHAS="$*"; }
case "$e" in
  1) titulo="Instale a Jornada na sua máquina"; seguinte="trilha/02_a_jornada/README.md"
     bin=$(command -v jornada 2>/dev/null || true)
     [ -n "$bin" ] || [ ! -x "$HOME/.local/bin/jornada" ] || bin="$HOME/.local/bin/jornada"
     if [ -z "$bin" ]; then
       falhou "não achei o comando jornada: instale com bash ~/.local/share/jornada/install.sh (passo 3)"
     elif versao=$("$bin" --versao 2>/dev/null) && [ -n "$versao" ]; then
       passou "o comando jornada responde: $versao"
     else
       falhou "o comando jornada existe, mas não respondeu: rode bash ~/.local/share/jornada/install.sh de novo"
     fi
     # a pasta da Jornada: a que o comando jornada usa (ou a padrao do install.sh)
     app="${JORNADA_APP:-$HOME/.local/share/jornada}"
     if [ -n "$bin" ] && [ ! -d "$app/.git" ]; then
       outra=$(grep -o '"/[^"]*"' "$bin" 2>/dev/null | head -1 | tr -d '"'); outra="${outra%/abrir.py}"
       [ -z "$outra" ] || app="$outra"
     fi
     case "$(git -C "$app" remote get-url origin 2>/dev/null)" in
       *jornada_app*) passou "a Jornada veio de um git clone do jornada_app" ;;
       *) falhou "não achei a Jornada baixada com git clone em $app: veja o passo 2" ;;
     esac
     if [ -d "${JORNADA_CONFIG:-$HOME/.jornada}" ]; then passou "a Jornada já abriu na sua máquina"
     else falhou "a Jornada ainda não abriu na sua máquina: rode jornada (passo 4)"; fi ;;
  2) titulo="A Jornada e o terminal"; seguinte="trilha/03_git/README.md"
     [ -f saida/verificar.ok ] && passou "make verificar rodou até o fim" || falhou "falta rodar make verificar (ele grava saida/verificar.ok)" ;;
  3) titulo="Git: o repositório é do curso, o trabalho é seu"; seguinte="trilha/04_comandos/README.md"
     if [ -s meu/apresentacao.md ]; then passou "meu/apresentacao.md existe"; else falhou "falta o arquivo meu/apresentacao.md, com a sua apresentação"; fi
     if [ -s meu/apresentacao.md ] && git check-ignore -q meu/apresentacao.md; then passou "o git ignora a pasta meu/ (o que é seu fica fora do curso)"; fi
     mudados=$(git status --porcelain --untracked-files=no | wc -l | tr -d ' ')
     [ "$mudados" = 0 ] && passou "nenhum arquivo do curso modificado" \
       || falhou "$mudados arquivo(s) do curso modificado(s): veja com git status e devolva com git restore <arquivo>" ;;
  4) titulo="Comandos com campos"; seguinte="trilha/05_seu_repositorio/README.md"
     nome=$(nome_da_saudacao); r=$?
     if [ $r = 1 ]; then falhou "falta o arquivo saida/saudacao.txt: rode make saudacao nome=SeuNome"
     elif [ $r = 2 ]; then falhou "saida/saudacao.txt foi editado na mão: gere de novo com make saudacao nome=SeuNome"
     elif [ -z "$nome" ] || [ "$nome" = "Fulano de Tal" ]; then falhou "a saudação está sem o seu nome: rode make saudacao nome=SeuNome"
     else passou "saida/saudacao.txt saiu do make saudacao, com o nome $nome"; fi ;;
  5) titulo="O seu repositório: status, diff, commit e push"; seguinte="o README principal: os chamados do dia a dia"
     r=meu/meu-repo
     if [ ! -d "$r/.git" ]; then
       falhou "falta criar o repositório: mkdir -p meu/meu-repo, cd meu/meu-repo e git init -b main"
     else
       passou "meu/meu-repo é um repositório git"
       if [ -n "$(git -C "$r" config user.name)" ] && [ -n "$(git -C "$r" config user.email)" ]; then
         passou "o git sabe quem é você: $(git -C "$r" config user.name)"
       else falhou "falta dizer ao git quem é você: git config --global user.name \"Seu Nome\" e user.email"; fi
       ramo=$(git -C "$r" symbolic-ref --short HEAD 2>/dev/null)
       n=$(git -C "$r" rev-list --count HEAD 2>/dev/null || echo 0)
       if [ "$n" -ge 2 ]; then passou "$n commits em $ramo"
       else falhou "são pelo menos 2 commits (o primeiro e o da mudança), e há $n: veja os passos 3 e 4"; fi
       if [ -n "$(git -C "$r" log --diff-filter=M --format=%h 2>/dev/null | head -1)" ]; then
         passou "um commit muda um arquivo que já existia: o ciclo status, diff e commit"
       elif [ "$n" -ge 2 ]; then falhou "falta o passo 4: mude o notas.md, confira com git diff e faça um commit"; fi
       if [ -z "$(git -C "$r" status --porcelain)" ]; then passou "nada esquecido fora de um commit (git status limpo)"
       else falhou "há mudanças fora de um commit: veja com git status, depois git add e git commit"; fi
       if ! git -C "$r" remote get-url origin >/dev/null 2>&1; then
         falhou "falta o remoto: git init --bare ../nuvem.git e git remote add origin ../nuvem.git (passo 5)"
       elif [ "$n" -ge 1 ]; then
         la=$(GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="ssh -o BatchMode=yes" git -C "$r" ls-remote origin "refs/heads/$ramo" 2>/dev/null | cut -f1)
         if [ -z "$la" ]; then falhou "falta o push: git push -u origin $ramo (e o remoto precisa responder)"
         elif [ "$la" = "$(git -C "$r" rev-parse HEAD)" ]; then passou "o remoto tem os seus commits: o push foi feito"
         else falhou "o remoto está atrás dos seus commits: rode git push de novo"; fi
       fi
     fi ;;
  *) echo "uso: make conferir e=N   (N é a etapa, de 1 a 5)   ou   make conferir c=j1   (um chamado)"; exit 2 ;;
esac
echo
if [ -n "$FALHAS" ]; then echo -e "${R}❌ Etapa $e ainda não: $FALHAS${F}"; exit 1; fi
echo -e "${V}✅ Etapa $e conferida ($titulo).${F} Siga para: $seguinte"
