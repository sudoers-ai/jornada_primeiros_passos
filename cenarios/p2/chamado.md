# Uma mudança quebrou o site

**De:** Davi, do Site

> No repositório `chamados/p2_site`, o último commit trocou o preço do frete por um texto
> quebrado. Desfaça essa mudança **sem apagar a história**: o time quer ver no log o
> erro e a correção.

**Está resolvido quando:** o `index.txt` volta a ter o frete certo, por um commit novo, e o commit com o erro continua na história.

## Como resolver

**1.** No terminal da disciplina, entre no repositório e veja o último commit:

```bash
cd chamados/p2_site
git log -p -1
```

**2.** Desfaça a mudança com um commit novo.

**3.** Volte para a pasta da disciplina:

```bash
cd ../..
```

**4.** Confira: `make conferir c=p2` (na Jornada, o botão **Conferir**).
