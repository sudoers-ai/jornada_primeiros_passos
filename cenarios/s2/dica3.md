**Dica 3: como resolver.** No terminal da disciplina:

```bash
cd chamados/s2_calc
git bisect start main $(git rev-list --max-parents=0 main)
git bisect run ./teste.sh
git bisect reset
```

O `bisect run` termina com "<hash> is the first bad commit" (no git mais novo, a frase é
"<hash> is the first 'bad' commit"). Volte para a pasta da disciplina e
escreva o hash no fim de `chamados/s2.txt` (troque `a1b2c3d` pelo hash que o bisect achou):

```bash
cd ../..
echo a1b2c3d >> chamados/s2.txt
```

Depois, `make conferir c=s2` (na Jornada, o botão **Conferir**).
