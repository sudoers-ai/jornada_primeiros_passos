# j2: a saudacao com o nome errado (gerada pelo comando, com a verificacao certa)
[ -f saida/saudacao.txt ] && cp saida/saudacao.txt "$ESTADO/j2.saudacao"
gravar_saudacao "Fulano de Tal"
