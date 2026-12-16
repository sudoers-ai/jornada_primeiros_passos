**Dica 3: como resolver.** Dentro de `chamados/p3_texto`:

```bash
git switch -c correcao
sed -i.bak 's/recieve/receber/' manual.md && rm manual.md.bak
git commit -am "corrige recieve para receber"
```

Depois: `make conferir c=p3`.
