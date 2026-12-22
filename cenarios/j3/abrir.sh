# j3: um arquivo do aluno na raiz do repositorio
precisa_git
if [ -f anotacoes.txt ] && [ "$(cksum < anotacoes.txt)" != "$(cat "$ESTADO/j3.cksum" 2>/dev/null)" ]; then
  copiar anotacoes.txt chamados/j3 .txt      # o aluno mudou, ou ja tinha um com esse nome
fi
printf 'Minhas anotações da aula\n- make ajuda lista os comandos\n- git status mostra o que mudou\n- aberto em %s\n' "$(date '+%d/%m/%Y %H:%M:%S')" > anotacoes.txt
cksum < anotacoes.txt > "$ESTADO/j3.cksum"
