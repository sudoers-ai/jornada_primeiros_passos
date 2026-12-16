# Dois ramos mexeram na mesma linha

**De:** Fábio, da Plataforma

> Em `chamados/s1_config`, o ramo `timeout` mudou o tempo limite para 30, e a `main`
> mudou a mesma linha para ligar o cache. Junte o ramo `timeout` na `main`, ficando com
> as **duas** mudanças.

**Está resolvido quando:** a `main` tem um merge do ramo `timeout`, e a linha do servidor fica com `timeout=30` e `cache=sim`, sem os marcadores de conflito.

## Como resolver

1. Entre: `cd chamados/s1_config` e tente: `git merge timeout`
2. Resolva o conflito e termine o merge.
3. Volte (`cd ../..`) e confira: `make conferir c=s1`
