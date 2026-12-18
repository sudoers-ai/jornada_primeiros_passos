# Quem mudou o horário da reunião?

**De:** Teresa, diretora de Operações

> A agenda do time fica num repositório próprio, `chamados/p1_agenda`. Alguém mudou o
> horário da reunião de segunda, e ninguém assume. Descubra quem foi e escreva o nome
> em `chamados/p1.txt`.

**Está resolvido quando:** `chamados/p1.txt` tem o nome de quem mudou o horário, e só ele.

## Como resolver

**1.** No terminal da disciplina, entre no repositório da agenda e veja a história:

```bash
cd chamados/p1_agenda
git log
```

**2.** Ache o commit que mudou o horário da reunião de segunda.

**3.** Volte para a pasta da disciplina e escreva o nome em `chamados/p1.txt`:

```bash
cd ../..
```

**4.** Confira: `make conferir c=p1` (na Jornada, o botão **Conferir**).
