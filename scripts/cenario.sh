#!/usr/bin/env bash
# ==========================================================================
# Os chamados do dia a dia: um problema de verdade, criado no seu ambiente.
#
#   make cenario c=j1     abre o chamado j1 (cria o problema e mostra o pedido)
#   make dica c=j1        a proxima dica (sao 3: onde olhar, o que esta errado,
#                         como resolver)
#   make conferir c=j1    resolveu? sem estragar o resto?
#   make cenarios         os chamados: abertos, resolvidos e as dicas vistas
#   make cenario c=0      desfaz os chamados abertos (os seus arquivos ficam)
#
# Abrir de novo refaz o problema: o que voce mudou fica antes em chamados/, com .anterior no nome.
#
# Cada chamado e uma pasta em cenarios/<c>/ (veja cenarios/README.md). O
# estado fica em .cenarios/, fora do git. O repositorio nao cuida de pontos
# nem do relogio: isso e da Jornada.
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh

ESTADO=.cenarios
ORDEM="j1 j2 j3 p1 p2 p3 s1 s2 s3"
mkdir -p "$ESTADO"

# negrito de verdade (bytes), para o sed do md(); \140 e a crase
NB=$(printf '\033[1m'); NF=$(printf '\033[0m'); CRASE=$(printf '\140')

existentes() { local c; for c in $ORDEM; do [ -f "cenarios/$c/chamado.md" ] && echo "$c"; done; return 0; }
existe()     { [ -n "$1" ] && [ -f "cenarios/$1/chamado.md" ]; }
titulo()     { sed -n 's/^# //p' "cenarios/$1/chamado.md" | head -1; }
agora()      { date +%Y-%m-%dT%H:%M:%S; }
md() {   # markdown simples, legivel no terminal
  sed -E -e '/^[[:space:]]*<!--.*-->[[:space:]]*$/d' -e "/^${CRASE}${CRASE}${CRASE}/d" -e "s/^#+ (.*)/${NB}\1${NF}/" -e "s/\*\*([^*]+)\*\*/${NB}\1${NF}/g" \
         -e 's/^>/│/' -e 's/^/  /' "$1" | tr -d "$CRASE"
}
desconhecido() {
  echo -e "${R}❌ Chamado desconhecido: ${1:-(vazio)}.${F} Os que existem: $(existentes | tr '\n' ' ')"
  exit 1
}

# ---- o que os scripts de cada chamado (abrir.sh, desfazer.sh, conferir.sh) usam
FALHAS=""
passou() { echo -e "  ${V}✅${F} $*"; }
falhou() { echo -e "  ${R}❌${F} $*"; [ -n "$FALHAS" ] || FALHAS="$*"; }
recusa() { echo; echo -e "${R}❌ $*${F}"; exit 1; }          # falta um pre-requisito
precisa_git() { git rev-parse --is-inside-work-tree >/dev/null 2>&1 || recusa "Esta pasta não é um repositório git. Baixe com git clone (veja o README)."; }
# um repositorio de brinquedo em chamados/, que o git do curso ignora
novo_repo() {   # novo_repo <pasta>
  rm -rf "$1"; mkdir -p "$1"
  ( cd "$1" && git init -q 2>/dev/null && git symbolic-ref HEAD refs/heads/main \
    && git config user.name "Aluno da Liga" && git config user.email "aluno@liga.local" \
    && git config commit.gpgsign false && git config core.autocrlf false && git config advice.detachedHead false )
}
commit_como() {   # commit_como <pasta> <autor> <dia AAAA-MM-DD> <mensagem>
  local email quando
  email="$(echo "$2" | tr 'A-Z ' 'a-z.')@liga.local"; quando="$3T10:00:00-03:00"
  ( cd "$1" && git add -A && GIT_AUTHOR_NAME="$2" GIT_AUTHOR_EMAIL="$email" GIT_AUTHOR_DATE="$quando" \
      GIT_COMMITTER_NAME="$2" GIT_COMMITTER_EMAIL="$email" GIT_COMMITTER_DATE="$quando" git commit -q -m "$4" )
}
limpo() { [ -z "$(git -C "$1" status --porcelain)" ]; }
# ---- antes de apagar ou trocar algo que o aluno mudou, uma copia: .anterior, .anterior2, .anterior3...
copiar() {   # copiar <origem> <destino sem o .anterior> [extensao]: nunca por cima de outra copia
  local destino="$2.anterior${3:-}" n=2
  while [ -e "$destino" ]; do destino="$2.anterior$n${3:-}"; n=$((n + 1)); done
  mkdir -p chamados
  if ! cp -Rp "$1" "$destino" 2>/dev/null; then
    rm -rf "$destino"      # so a copia pela metade
    recusa "Não consegui guardar a sua versão de $1. Nada foi apagado."
  fi
  echo -e "  ${C}A versão que você tinha de $1 ficou em $destino${F}"
}
repo_do() {   # o repositorio de brinquedo do chamado, so ele: outra pasta que o aluno crie ao lado nao conta
  local r; r=$(sed -n 's/^r=\(chamados\/[A-Za-z0-9_]*\);.*/\1/p' "cenarios/$1/abrir.sh" | head -1)
  if [ -n "$r" ] && [ -d "$r" ]; then echo "$r"; fi
}
retrato() {   # o que ha num repositorio: ramo, ramos e commits (ate os fora de ramo), preparado e arquivos
  ( cd "$1" 2>/dev/null || exit 0
    export GIT_DIR=.git GIT_WORK_TREE=.      # sem o .git dele, nao vale o do curso
    cat .git/HEAD; git for-each-ref; git rev-list --all --reflog | sort; git diff --cached; git diff
    find . -path ./.git -prune -o -type f -exec cksum {} + | sort ) 2>/dev/null | cksum
}
guardar() {   # guardar <c>: copia o repositorio, se mudou desde que o chamado abriu
  local r; r=$(repo_do "$1")
  [ -n "$r" ] || return 0
  [ "$(retrato "$r")" = "$(cat "$ESTADO/$1.inicial" 2>/dev/null)" ] || copiar "$r" "$r"
}
# um arquivo de resposta em chamados/: guarda a versao anterior, se for diferente
entregar() {   # entregar <arquivo> <conteudo>
  mkdir -p chamados
  if [ -f "$1" ] && ! printf '%s\n' "$2" | cmp -s - "$1"; then copiar "$1" "${1%.*}" ".${1##*.}"; fi
  printf '%s\n' "$2" > "$1"
}
resposta() { grep -v '^[[:space:]]*#' "$1" 2>/dev/null | tr -s '[:space:]' ' '; }   # o arquivo sem os comentarios

# -------------------------------------------------------------- comandos
abrir() {
  local c="$1" x repo pastas feitos=""
  if [ "$c" = 0 ]; then
    for x in $(existentes); do
      [ -f "$ESTADO/$x.aberto" ] || continue
      ( CHAMADO=$x; . "cenarios/$x/desfazer.sh" ) || exit 1
      rm -f "$ESTADO/$x.aberto"; feitos="$feitos $x"
    done
    if [ -z "$feitos" ]; then echo "  Nenhum chamado aberto. Para ver todos: make cenarios"; return 0; fi
    echo -e "${V}✅ Desfeito(s):$feitos.${F} Os seus arquivos em chamados/ continuam lá."
    return 0
  fi
  existe "$c" || desconhecido "$c"
  if [ -f "cenarios/$c/consulta.sql" ]; then
    mkdir -p chamados
    if [ -f "chamados/$c.sql" ] && ! cmp -s "chamados/$c.sql" "cenarios/$c/consulta.sql"; then
      cp "chamados/$c.sql" "chamados/$c.anterior.sql"
      echo -e "  ${C}A versão que você tinha de chamados/$c.sql ficou em chamados/$c.anterior.sql${F}"
    fi
    cp "cenarios/$c/consulta.sql" "chamados/$c.sql"
  fi
  guardar "$c"
  ( CHAMADO=$c; . "cenarios/$c/abrir.sh" ) || exit 1
  repo=$(repo_do "$c"); [ -z "$repo" ] || retrato "$repo" > "$ESTADO/$c.inicial"
  agora > "$ESTADO/$c.aberto"
  rm -f "$ESTADO/$c.resolvido"
  echo
  md "cenarios/$c/chamado.md"
  echo
  pastas=$(for x in "$repo" chamados/"$c".*; do
    case "$x" in *.anterior*) ;; ?*) [ ! -e "$x" ] || echo "     $(pwd)/$x" ;; esac
  done)
  if [ -n "$pastas" ]; then
    echo -e "  ${N}📂 Onde fica:${F} ${C}(os caminhos do chamado são a partir de $(pwd))${F}"
    echo "$pastas"
    echo
  fi
  echo -e "  ${N}✅ Conferir:${F} make conferir c=$c      ${N}💡 Travou?${F} make dica c=$c"
  echo
  echo -e "${V}✅ Chamado $c aberto.${F}"
}

dica() {
  local c="$1" n i
  existe "$c" || desconhecido "$c"
  if [ ! -f "$ESTADO/$c.aberto" ] && [ ! -f "$ESTADO/$c.resolvido" ]; then
    echo -e "${R}❌ Abra o chamado primeiro:${F} make cenario c=$c"; exit 1
  fi
  n=$(cat "$ESTADO/$c.dicas" 2>/dev/null || echo 0)
  if [ "$n" -ge 3 ]; then
    echo "  Você já viu as 3 dicas. Aqui estão de novo:"; echo
    for i in 1 2 3; do md "cenarios/$c/dica$i.md"; echo; done
    return 0
  fi
  n=$((n + 1))
  echo; md "cenarios/$c/dica$n.md"; echo
  echo "$n" > "$ESTADO/$c.dicas"
  if [ "$n" -lt 3 ]; then echo -e "  ${C}(dica $n de 3; a próxima: make dica c=$c)${F}"; else echo -e "  ${C}(dica 3 de 3)${F}"; fi
}

listar() {
  local nivel l nome deste c s d
  echo; echo -e "  ${N}Chamados do dia a dia${F}  ${C}(abra um com: make cenario c=j1)${F}"
  for nivel in "j:🟢 Júnior" "p:🟡 Pleno" "s:🔴 Sênior"; do
    l=${nivel%%:*}; nome=${nivel#*:}; echo
    deste=$(existentes | grep "^$l" || true)
    if [ -z "$deste" ]; then echo -e "  $nome  ${C}(ainda não chegaram)${F}"; continue; fi
    echo "  $nome"
    for c in $deste; do
      if [ -f "$ESTADO/$c.resolvido" ]; then s="${V}✅ resolvido${F}"
      elif [ -f "$ESTADO/$c.aberto" ]; then s="${A}⏳ aberto${F}"
      else s="${C}—${F}"; fi
      d=$(cat "$ESTADO/$c.dicas" 2>/dev/null || echo 0)
      [ "$d" -gt 0 ] && s="$s ${C}· $d dica(s)${F}"
      echo -e "    $c  $(titulo "$c")  $s"
    done
  done
  echo
}

conferir() {
  local c="$1"
  existe "$c" || desconhecido "$c"
  if [ ! -f "$ESTADO/$c.aberto" ]; then
    echo -e "${R}❌ O chamado $c não está aberto. Abra com: make cenario c=$c${F}"; exit 1
  fi
  echo; echo -e "  ${N}$c${F} — $(titulo "$c")"
  CHAMADO=$c
  . "cenarios/$c/conferir.sh"
  echo
  if [ -n "$FALHAS" ]; then echo -e "${R}❌ Ainda não: $FALHAS${F}"; exit 1; fi
  agora > "$ESTADO/$c.resolvido"
  echo -e "${V}✅ Chamado $c resolvido.${F}"
}

case "${1:-}" in
  abrir|conferir)
    "$1" "$(echo "${2:-}" | tr 'A-Z' 'a-z')" ;;
  dica)   dica "$(echo "${2:-}" | tr 'A-Z' 'a-z')" ;;
  listar) listar ;;
  *) echo "uso: bash scripts/cenario.sh abrir|dica|conferir <c>   |   bash scripts/cenario.sh listar"; exit 2 ;;
esac
