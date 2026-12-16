# Tem um arquivo seu no lugar errado

**De:** Bia, da Organização

> Alguém salvou `anotacoes.txt` na raiz do repositório. Ele é seu, não do curso: o git
> fica mostrando ele como novo, e um dia ele vai parar num commit. Guarde na pasta
> `meu/`, que o git ignora, sem perder nada do que está escrito.

**Está resolvido quando:** `anotacoes.txt` está em `meu/`, inteiro, e o git não mostra mais o arquivo.

## Como resolver

**1.** No terminal da disciplina, veja o que o git acha:

```bash
git status
```

**2.** Mude o arquivo de lugar.

**3.** Confira: `make conferir c=j3` (na Jornada, o botão **Conferir**).
