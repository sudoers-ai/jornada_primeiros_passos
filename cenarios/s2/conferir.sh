# s2: o hash do primeiro commit ruim
r=chamados/s2_calc; ruim=$(cat "$ESTADO/s2.ruim")
hash=$(resposta chamados/s2.txt | grep -oE '[0-9a-f]{7,40}' | head -1)
if [ -z "$hash" ]; then falhou "chamados/s2.txt está sem um hash (7 letras e números, como a1b2c3d)"
elif [ "${ruim#"$hash"}" != "$ruim" ]; then passou "o primeiro commit que falha é o $hash"
elif git -C "$r" cat-file -e "$hash^{commit}" 2>/dev/null; then
  if git -C "$r" merge-base --is-ancestor "$ruim" "$hash"; then falhou "o teste falha no $hash, mas ele não é o primeiro: procure mais para trás"
  else falhou "no $hash o teste ainda passa: o primeiro que falha vem depois"; fi
else falhou "$hash não é um commit de chamados/s2_calc"; fi
