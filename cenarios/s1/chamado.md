# Dois ramos mexeram na mesma linha

**De:** Mariana, da Plataforma de Dados

> Em `chamados/s1_config`, o ramo `timeout` mudou o tempo limite para 30, e a `main`
> mudou a mesma linha para ligar o cache. Junte o ramo `timeout` na `main`, ficando com
> as **duas** mudanças.

**Está resolvido quando:** a `main` tem um merge do ramo `timeout`, e a linha do servidor fica com `timeout=30` e `cache=sim`, sem os marcadores de conflito.

## Como resolver

**1.** No terminal da disciplina, entre no repositório e tente o merge:

```bash
cd chamados/s1_config
git merge timeout
```

**2.** Resolva o conflito e termine o merge.

**3.** Volte para a pasta da disciplina:

```bash
cd ../..
```

**4.** Confira: `make conferir c=s1` (na Jornada, o botão **Conferir**).
