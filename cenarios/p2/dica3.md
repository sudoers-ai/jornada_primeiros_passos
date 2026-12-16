**Dica 3: como resolver.** No terminal da disciplina:

```bash
cd chamados/p2_site
git revert --no-edit HEAD
git log --oneline
cd ../..
```

No `git log --oneline` aparecem o erro e a correção: o revert desfaz sem apagar a história.
Depois, `make conferir c=p2` (na Jornada, o botão **Conferir**).
