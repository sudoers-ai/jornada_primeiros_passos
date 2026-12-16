# s2: 40 commits; o teste comeca a falhar num commit sorteado
precisa_git
r=chamados/s2_calc; novo_repo "$r"
k=$(( RANDOM % 28 + 8 ))
printf '#!/bin/sh\n# a calculadora da Liga\nsoma() { echo $(( $1 + $2 )); }\n' > "$r/calc.sh"
printf '#!/bin/sh\n# o teste: 2 + 3 tem que dar 5\n. ./calc.sh\n[ "$(soma 2 3)" = 5 ] && echo "ok" && exit 0\necho "FALHOU: 2 + 3 deu $(soma 2 3)"; exit 1\n' > "$r/teste.sh"
chmod +x "$r/calc.sh" "$r/teste.sh"
printf 'versao 1\n' > "$r/VERSAO"
commit_como "$r" "Gabi Torres" 2026-10-01 "calculadora e teste"
for n in $(seq 2 40); do
  printf 'versao %s\n' "$n" > "$r/VERSAO"
  if [ "$n" = "$k" ]; then
    sed 's/\$1 + \$2/$1 - $2 + 0/' "$r/calc.sh" > "$r/x" && mv "$r/x" "$r/calc.sh" && chmod +x "$r/calc.sh"
  fi
  commit_como "$r" "Gabi Torres" "2026-10-$(printf %02d $(( (n % 28) + 1 )))" "versao $n"
  [ "$n" = "$k" ] && git -C "$r" rev-parse HEAD > "$ESTADO/s2.ruim"
done
entregar chamados/s2.txt "# Chamado s2: o hash do primeiro commit em que o teste falha
# Escreva abaixo. (As linhas que começam com # não contam.)
"
