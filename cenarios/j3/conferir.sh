# j3: o arquivo esta em meu/, inteiro, e o git nao mostra mais
[ -f anotacoes.txt ] && falhou "anotacoes.txt ainda está na raiz do repositório" || passou "anotacoes.txt saiu da raiz"
if [ ! -f meu/anotacoes.txt ]; then falhou "falta meu/anotacoes.txt"
elif [ "$(cksum < meu/anotacoes.txt)" = "$(cat "$ESTADO/j3.cksum")" ]; then passou "meu/anotacoes.txt está inteiro"
else falhou "meu/anotacoes.txt está diferente do original: guarde sem mudar o que está escrito"; fi
git status --porcelain | grep -q anotacoes && falhou "o git ainda mostra o arquivo (git status)" || passou "o git não mostra mais o arquivo"
