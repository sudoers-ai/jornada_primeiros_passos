# j1: o arquivo voltou, igual ao do curso
if [ ! -f docs/boas_vindas.md ]; then falhou "docs/boas_vindas.md ainda não voltou (veja com git status)"
elif git diff --quiet HEAD -- docs/boas_vindas.md; then passou "docs/boas_vindas.md está de volta, igual ao do curso"
else falhou "docs/boas_vindas.md voltou, mas diferente do curso: peça ao git a versão do repositório"; fi
