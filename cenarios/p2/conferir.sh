# p2: o frete voltou por um commit novo, e o erro continua na historia
r=chamados/p2_site; bom=$(cat "$ESTADO/p2.bom"); ruim=$(cat "$ESTADO/p2.ruim")
[ -d "$r/.git" ] || recusa "chamados/p2_site sumiu: abra o chamado de novo (make cenario c=p2)"
if git -C "$r" diff --quiet "$bom" HEAD -- index.txt; then passou "index.txt voltou a ter o frete certo"
else falhou "o index.txt do último commit ainda não é o de antes do erro"; fi
if git -C "$r" merge-base --is-ancestor "$ruim" HEAD 2>/dev/null; then
  [ "$(git -C "$r" rev-parse HEAD)" != "$ruim" ] && passou "o commit com o erro continua na história, com a correção depois" \
    || falhou "o último commit ainda é o do erro"
else falhou "o commit com o erro sumiu da história: o time quer ver o erro e a correção (revert, não reset)"; fi
limpo "$r" && passou "nada pendente no repositório" || falhou "há mudança sem commit em chamados/p2_site (git status)"
