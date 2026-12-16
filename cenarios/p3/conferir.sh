# p3: o ramo correcao com o texto certo; a main igual
r=chamados/p3_texto; main=$(cat "$ESTADO/p3.main")
[ -d "$r/.git" ] || recusa "chamados/p3_texto sumiu: abra o chamado de novo (make cenario c=p3)"
[ "$(git -C "$r" rev-parse main 2>/dev/null)" = "$main" ] && passou "a main está igual a antes" || falhou "a main mudou: a correção vai no ramo correcao"
if ! git -C "$r" rev-parse -q --verify correcao >/dev/null; then falhou "falta o ramo correcao (git branch)"
else
  texto=$(git -C "$r" show correcao:manual.md 2>/dev/null)
  if echo "$texto" | grep -q recieve; then falhou "no ramo correcao, o manual ainda diz recieve (fez o commit?)"
  elif echo "$texto" | grep -q "Para receber o código"; then passou "o ramo correcao tem o commit com receber"
  else falhou "no ramo correcao, o manual mudou mais do que a palavra: troque só recieve por receber"; fi
fi
limpo "$r" && passou "nada pendente no repositório" || falhou "há mudança sem commit em chamados/p3_texto (git status)"
