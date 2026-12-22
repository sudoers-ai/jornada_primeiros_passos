# j2: a saudacao com o nome errado (gerada pelo comando, com a verificacao certa)
# guarda a saudacao do aluno so na primeira abertura: ao abrir de novo, a que esta la e a do problema
# (ou uma que ele fez depois: essa ganha uma copia)
if [ -f saida/saudacao.txt ] && [ "$(nome_da_saudacao)" != "Fulano de Tal" ]; then
  if [ ! -f "$ESTADO/j2.saudacao" ]; then
    cp saida/saudacao.txt "$ESTADO/j2.saudacao" || recusa "Não consegui guardar a sua versão de saida/saudacao.txt. Nada foi apagado."
  elif ! cmp -s saida/saudacao.txt "$ESTADO/j2.saudacao"; then copiar saida/saudacao.txt chamados/j2 .txt; fi
fi
gravar_saudacao "Fulano de Tal"
