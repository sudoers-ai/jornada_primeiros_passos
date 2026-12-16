# j2: devolve a saudacao que o aluno tinha
if [ -f "$ESTADO/j2.saudacao" ]; then mv "$ESTADO/j2.saudacao" saida/saudacao.txt
elif [ "$(nome_da_saudacao)" = "Fulano de Tal" ]; then rm -f saida/saudacao.txt; fi
true
