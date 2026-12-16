**Dica 3: como resolver.** No terminal da disciplina:

```bash
cd chamados/p1_agenda
git log -S "11h" --format="%an: %s"
cd ../..
```

O `git log -S "11h"` mostra só o commit que pôs o "11h" na agenda, com o autor. Escreva o nome no
fim de `chamados/p1.txt` (troque `Nome Sobrenome` pelo nome que apareceu):

```bash
echo "Nome Sobrenome" >> chamados/p1.txt
```

Depois, `make conferir c=p1` (na Jornada, o botão **Conferir**).
