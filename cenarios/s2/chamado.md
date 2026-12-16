# Desde quando o teste falha?

**De:** Gabi, da Qualidade

> Em `chamados/s2_calc`, o teste (`./teste.sh`) passava no começo, e hoje falha. São 40
> commits. Ache o **primeiro** commit em que ele falha e escreva o código dele (o hash
> curto, como `a1b2c3d`) em `chamados/s2.txt`.

**Está resolvido quando:** `chamados/s2.txt` tem o hash do primeiro commit em que o teste falha.

## Como resolver

**1.** No terminal da disciplina, entre no repositório e rode o teste:

```bash
cd chamados/s2_calc
./teste.sh
```

**2.** Ache o primeiro commit que falha (um por um cansa: o git tem um jeito melhor).

**3.** Volte para a pasta da disciplina e escreva o hash em `chamados/s2.txt`:

```bash
cd ../..
```

**4.** Confira: `make conferir c=s2` (na Jornada, o botão **Conferir**).
