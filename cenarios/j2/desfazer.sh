# j2: devolve a saudacao que o aluno tinha (se ele fez outra depois, essa ganha uma copia)
if [ -f "$ESTADO/j2.saudacao" ]; then
  if [ -f saida/saudacao.txt ] && [ "$(nome_da_saudacao)" != "Fulano de Tal" ] \
     && ! cmp -s saida/saudacao.txt "$ESTADO/j2.saudacao"; then copiar saida/saudacao.txt chamados/j2 .txt; fi
  mv "$ESTADO/j2.saudacao" saida/saudacao.txt
elif [ "$(nome_da_saudacao)" = "Fulano de Tal" ]; then rm -f saida/saudacao.txt; fi
true
