**Dica 3: como resolver.** Dentro de `chamados/s3_relatorio`:
`git rm --cached saida/resultado.csv` e `git commit -m "para de versionar a saida"`. O arquivo fica
no disco, e o `git status` fica limpo. Depois: `make conferir c=s3`.
