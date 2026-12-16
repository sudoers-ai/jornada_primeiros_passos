# Corrija num ramo, não na principal

**De:** Elisa, da Revisão

> O `chamados/p3_texto/manual.md` tem um erro: "recieve" no lugar de "receber". Corrija
> num ramo novo, chamado `correcao`, com um commit. A `main` não pode mudar: eu reviso
> antes de juntar.

**Está resolvido quando:** o ramo `correcao` tem um commit com o texto certo, e a `main` está igual a antes.

## Como resolver

**1.** No terminal da disciplina, entre no repositório e veja os ramos:

```bash
cd chamados/p3_texto
git branch
```

**2.** Crie o ramo, corrija e faça o commit.

**3.** Volte para a pasta da disciplina:

```bash
cd ../..
```

**4.** Confira: `make conferir c=p3` (na Jornada, o botão **Conferir**).
