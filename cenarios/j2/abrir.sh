# j2: a saudacao com o nome errado (gerada pelo comando, com a verificacao certa)
# guarda a saudacao do aluno so na primeira abertura: ao abrir de novo, a que esta la e a do problema
if [ ! -f "$ESTADO/j2.saudacao" ] && [ -f saida/saudacao.txt ] && [ "$(nome_da_saudacao)" != "Fulano de Tal" ]; then
  cp saida/saudacao.txt "$ESTADO/j2.saudacao"
fi
gravar_saudacao "Fulano de Tal"
