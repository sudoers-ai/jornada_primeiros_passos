# s3: fora do repositorio, no disco, e o status limpo
r=chamados/s3_relatorio
[ -d "$r/.git" ] || recusa "chamados/s3_relatorio sumiu: abra o chamado de novo (make cenario c=s3)"
[ -f "$r/saida/resultado.csv" ] && passou "saida/resultado.csv continua no disco" || falhou "saida/resultado.csv sumiu do disco: era para continuar lá"
if [ -n "$(git -C "$r" ls-tree HEAD saida/resultado.csv)" ]; then falhou "saida/resultado.csv ainda está no último commit"
else passou "saida/resultado.csv saiu do repositório"; fi
grep -q '^saida/' "$r/.gitignore" 2>/dev/null && passou "o .gitignore continua com saida/" || falhou "o .gitignore precisa continuar com saida/"
limpo "$r" && passou "git status limpo" || falhou "o git status ainda mostra mudanças (falta o commit?)"
