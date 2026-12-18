# 3 · Git: o repositório é do curso, o trabalho é seu

> ⬅️ [Etapa 2](../02_a_jornada/README.md) · [README principal](../../README.md) · Etapa 3 de 5

## Por que esta etapa

Você baixou a disciplina com `git clone`, e o botão **Atualizar** da Jornada é um `git pull`:
ele traz as correções do curso. Para isso funcionar sem conflito, a regra é uma só: **não
edite os arquivos do curso**. O que é seu vai em `meu/`, uma pasta que o git ignora.

## Passo a passo

**1. Veja o estado da sua cópia:**

```bash
git status
```

Saída esperada: **nothing to commit, working tree clean**, ou só arquivos novos seus. Um arquivo
em **modified** é um arquivo do curso que mudou: devolva com `git restore <arquivo>`.

**2. Veja a história do repositório:**

```bash
git log --oneline -5
```

Cada linha é um commit: um código curto (o hash) e a mensagem de quem fez.

**3. Crie a sua apresentação em `meu/`:**

```bash
mkdir -p meu && echo "Olá, eu sou ... e quero aprender ..." > meu/apresentacao.md
```

Troque os `...` pelo que quiser (ou edite o arquivo depois). Rode `git status` de novo: o arquivo
**não aparece**. É o `.gitignore` (`cat .gitignore`) dizendo ao git que `meu/` é seu.

> **Se deu errado:** se `meu/apresentacao.md` aparecer no `git status`, você está em outra pasta.
> Confira com `pwd`: tem que terminar em `jornada_primeiros_passos`.

## Antes de seguir

```bash
make conferir e=3
```

<!-- videos:inicio -->
## 🎬 Vídeos desta etapa

- [Aula 02 -  Git New Game](https://www.youtube.com/watch?v=FGNX5V7Ug-8)
<!-- videos:fim -->

---

# ➡️ Continue em [trilha/04_comandos/README.md](../04_comandos/README.md)
