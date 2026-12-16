# Uma mudança quebrou o site

**De:** Davi, do Site

> No repositório `chamados/p2_site`, o último commit trocou o preço do frete por um texto
> quebrado. Desfaça essa mudança **sem apagar a história**: o time quer ver no log o
> erro e a correção.

**Está resolvido quando:** o `index.txt` volta a ter o frete certo, por um commit novo, e o commit com o erro continua na história.

## Como resolver

1. Entre: `cd chamados/p2_site` e veja o último commit com `git log -p -1`
2. Desfaça a mudança com um commit novo.
3. Volte (`cd ../..`) e confira: `make conferir c=p2`
