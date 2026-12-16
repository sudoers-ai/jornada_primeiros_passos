# Quem mudou o horário da reunião?

**De:** Carla, da Secretaria

> A agenda do time fica num repositório próprio, `chamados/p1_agenda`. Alguém mudou o
> horário da reunião de segunda, e ninguém assume. Descubra quem foi e escreva o nome
> em `chamados/p1.txt`.

**Está resolvido quando:** `chamados/p1.txt` tem o nome de quem mudou o horário, e só ele.

## Como resolver

1. Entre no repositório da agenda: `cd chamados/p1_agenda`
2. Investigue a história com o `git log`.
3. Volte (`cd ../..`), escreva o nome em `chamados/p1.txt` e confira: `make conferir c=p1`
