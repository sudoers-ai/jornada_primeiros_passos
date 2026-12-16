# s3: um arquivo de saida commitado antes do .gitignore
precisa_git
r=chamados/s3_relatorio; novo_repo "$r"
mkdir -p "$r/saida"
printf '#!/bin/sh\n# gera o relatorio\ndate > saida/resultado.csv\n' > "$r/gera.sh"; chmod +x "$r/gera.sh"
printf 'dia,pedidos\n2026-11-01,120\n' > "$r/saida/resultado.csv"
commit_como "$r" "Hugo Alves" 2026-11-01 "relatorio"
printf 'saida/\n' > "$r/.gitignore"
commit_como "$r" "Hugo Alves" 2026-11-02 "ignora a saida"
printf 'dia,pedidos\n2026-11-01,120\n2026-11-02,135\n' > "$r/saida/resultado.csv"
