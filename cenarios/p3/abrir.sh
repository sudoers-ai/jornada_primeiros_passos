# p3: um erro de digitacao na main
precisa_git
r=chamados/p3_texto; novo_repo "$r"
printf '# Manual do aluno\n\nPara recieve o código da disciplina, fale com o professor no chat.\n' > "$r/manual.md"
commit_como "$r" "Elisa Prado" 2026-11-04 "manual do aluno"
git -C "$r" rev-parse main > "$ESTADO/p3.main"
