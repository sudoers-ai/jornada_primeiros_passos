**Dica 3: como resolver.** Dentro de `chamados/s2_calc`:

```bash
git bisect start main $(git rev-list --max-parents=0 main)
git bisect run ./teste.sh
git bisect reset
```

O `bisect run` termina com "is the first bad commit": copie o hash para `chamados/s2.txt` e rode
`make conferir c=s2`.
