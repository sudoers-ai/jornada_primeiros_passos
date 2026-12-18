# O .gitignore não funciona

**De:** Diego, da Engenharia de Dados

> Em `chamados/s3_relatorio`, a pasta `saida/` está no `.gitignore`, mas o git continua
> mostrando `saida/resultado.csv` modificado a cada execução. Faça o git parar de
> acompanhar esse arquivo, **sem apagar ele do disco**, com um commit.

**Está resolvido quando:** `saida/resultado.csv` continua no disco, mas fora do repositório, e o `git status` fica limpo.

## Como resolver

**1.** No terminal da disciplina, entre no repositório e veja o que o git acompanha:

```bash
cd chamados/s3_relatorio
git status
cat .gitignore
```

**2.** Tire o arquivo do repositório sem apagar do disco, e faça o commit.

**3.** Volte para a pasta da disciplina:

```bash
cd ../..
```

**4.** Confira: `make conferir c=s3` (na Jornada, o botão **Conferir**).
