# p1: um repositorio de agenda; um autor sorteado muda o horario de segunda
precisa_git
r=chamados/p1_agenda; novo_repo "$r"
set -- "Caio Reis" "Duda Ramos" "Enzo Pires"; quem=$(eval echo "\${$(( RANDOM % 3 + 1 ))}")
printf '# Agenda do time\n\nSegunda: reunião às 9h\nQuarta: revisão às 14h\nSexta: retrospectiva às 16h\n' > "$r/agenda.md"
commit_como "$r" "Ana Souza" 2026-11-02 "cria a agenda"
sed 's/revisão às 14h/revisão às 15h/' "$r/agenda.md" > "$r/x" && mv "$r/x" "$r/agenda.md"
commit_como "$r" "Bruno Lima" 2026-11-05 "revisão mais tarde"
sed 's/reunião às 9h/reunião às 11h/' "$r/agenda.md" > "$r/x" && mv "$r/x" "$r/agenda.md"
commit_como "$r" "$quem" 2026-11-09 "ajustes na agenda"
sed 's/retrospectiva às 16h/retrospectiva às 17h/' "$r/agenda.md" > "$r/x" && mv "$r/x" "$r/agenda.md"
commit_como "$r" "Fabi Costa" 2026-11-12 "retro às 17h"
echo "$quem" > "$ESTADO/p1.quem"
entregar chamados/p1.txt "# Chamado p1: quem mudou o horário da reunião de segunda?
# Escreva o nome abaixo. (As linhas que começam com # não contam.)
"
