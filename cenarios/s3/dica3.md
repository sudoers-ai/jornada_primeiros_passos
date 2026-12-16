**Dica 3: como resolver.** No terminal da disciplina:

```bash
cd chamados/s3_relatorio
git rm --cached saida/resultado.csv
git commit -m "para de versionar a saida"
git status
cd ../..
```

O arquivo fica no disco, e o `git status` fica limpo. Depois, `make conferir c=s3` (na Jornada, o
botão **Conferir**).
