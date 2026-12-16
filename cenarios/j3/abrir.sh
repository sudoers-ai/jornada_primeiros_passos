# j3: um arquivo do aluno na raiz do repositorio
precisa_git
printf 'Minhas anotações da aula\n- make ajuda lista os comandos\n- git status mostra o que mudou\n- aberto em %s\n' "$(date '+%d/%m/%Y %H:%M:%S')" > anotacoes.txt
cksum < anotacoes.txt > "$ESTADO/j3.cksum"
