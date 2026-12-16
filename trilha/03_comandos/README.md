# 3 · Comandos com campos

> ⬅️ [Etapa 2](../02_git/README.md) · [README principal](../../README.md) · Etapa 3 de 3

## Por que esta etapa

Muitos comandos pedem uma informação: qual etapa conferir, qual chamado abrir, qual arquivo
rodar. No terminal, ela vai depois do comando, como `e=3`. Na Jornada, vira uma caixa para
preencher ao lado do botão.

## Passo a passo

**1. Grave a sua saudação**, com o seu nome:

```bash
make saudacao nome="Seu Nome"
```

Saída esperada: **Olá, Seu Nome! Bem-vindo(a) à Liga Sudoers.** e **✅ saida/saudacao.txt gravado**.
Na Jornada, aba **Comandos**: o botão `saudacao` tem a caixa **nome**.

> **Se deu errado:** "Falta o seu nome" quer dizer que o campo foi vazio. Com espaço no nome, use aspas.

**2. Veja o arquivo:** `cat saida/saudacao.txt`. A terceira linha é uma verificação: editar o arquivo
na mão faz o `make conferir` perceber.

## Antes de seguir

```bash
make conferir e=3
make status
```

O `make status` deve terminar com **🏁 Trilha concluída**.

---

# ➡️ Agora, os chamados: volte ao [README principal](../../README.md#-chamados-do-dia-a-dia) e abra o `j1`
