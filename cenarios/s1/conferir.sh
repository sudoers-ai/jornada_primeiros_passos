# s1: merge do timeout na main, com as duas mudancas e sem marcadores
r=chamados/s1_config; ramo=$(cat "$ESTADO/s1.timeout")
[ -d "$r/.git" ] || recusa "chamados/s1_config sumiu: abra o chamado de novo (make cenario c=s1)"
if [ -f "$r/.git/MERGE_HEAD" ]; then falhou "o merge ainda não terminou: resolva, git add config.txt e git commit --no-edit"
elif git -C "$r" merge-base --is-ancestor "$ramo" main 2>/dev/null; then passou "a main tem o ramo timeout"
else falhou "a main ainda não tem o ramo timeout: git merge timeout"; fi
final=$(git -C "$r" show main:config.txt 2>/dev/null)
if echo "$final" | grep -qE '^(<<<<<<<|=======|>>>>>>>)'; then falhou "o config.txt da main ainda tem os marcadores de conflito"
elif echo "$final" | grep -q '^servidor: timeout=30 cache=sim$'; then passou "a linha do servidor ficou com timeout=30 e cache=sim"
elif grep -q '^servidor: timeout=30 cache=sim$' "$r/config.txt" 2>/dev/null; then falhou "o config.txt está certo na pasta, mas falta o commit: o último commit da main ainda não tem a linha com as duas mudanças (git commit)"
else falhou "a linha do servidor precisa ficar com as duas mudanças: timeout=30 e cache=sim"; fi
limpo "$r" && passou "nada pendente no repositório" || falhou "há mudança sem commit em chamados/s1_config (git status)"
