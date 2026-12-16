# j1: some um arquivo do curso
precisa_git
git ls-files --error-unmatch docs/boas_vindas.md >/dev/null 2>&1 || recusa "docs/boas_vindas.md não está no repositório. Atualize a disciplina."
rm -f docs/boas_vindas.md
