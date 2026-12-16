# O .gitignore não funciona

**De:** Hugo, da Engenharia

> Em `chamados/s3_relatorio`, a pasta `saida/` está no `.gitignore`, mas o git continua
> mostrando `saida/resultado.csv` modificado a cada execução. Faça o git parar de
> acompanhar esse arquivo, **sem apagar ele do disco**, com um commit.

**Está resolvido quando:** `saida/resultado.csv` continua no disco, mas fora do repositório, e o `git status` fica limpo.

## Como resolver

1. Entre: `cd chamados/s3_relatorio` e veja: `git status` e `cat .gitignore`
2. Tire o arquivo do repositório sem apagar do disco, e faça o commit.
3. Volte (`cd ../..`) e confira: `make conferir c=s3`
