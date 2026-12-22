# j3: tira o arquivo da raiz (se ainda estiver la)
if [ -f anotacoes.txt ] && [ "$(cksum < anotacoes.txt)" != "$(cat "$ESTADO/j3.cksum" 2>/dev/null)" ]; then
  copiar anotacoes.txt chamados/j3 .txt      # o aluno mudou, ou ja tinha um com esse nome
fi
rm -f anotacoes.txt "$ESTADO/j3.cksum"
