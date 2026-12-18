# p1: o nome certo, e nenhum outro autor
quem=$(cat "$ESTADO/p1.quem"); texto=$(resposta chamados/p1.txt | tr 'A-Z' 'a-z')
primeiro=$(echo "$quem" | cut -d' ' -f1 | tr 'A-Z' 'a-z')
outros=0; for n in ana bruno fabi caio duda enzo; do [ "$n" != "$primeiro" ] && echo "$texto" | grep -qw "$n" && outros=$((outros + 1)); done
if [ -z "$(echo "$texto" | tr -d ' ')" ]; then falhou "chamados/p1.txt está sem resposta"
elif ! echo "$texto" | grep -qw "$primeiro"; then falhou "não foi quem está em chamados/p1.txt: olhe o que cada commit mudou"
elif [ "$outros" -gt 0 ]; then falhou "chamados/p1.txt tem mais de um nome: a Teresa quer só quem mudou a segunda"
else passou "foi $quem, no commit \"ajustes na agenda\""; fi
