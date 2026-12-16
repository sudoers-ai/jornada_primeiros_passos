**Dica 3: como resolver.** No terminal da disciplina:

```bash
cd chamados/p3_texto
git switch -c correcao
sed -i.bak 's/recieve/receber/' manual.md && rm manual.md.bak
git commit -am "corrige recieve para receber"
cd ../..
```

Depois: `make conferir c=p3`.
