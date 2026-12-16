# Tem um arquivo seu no lugar errado

**De:** Bia, da Organização

> Alguém salvou `anotacoes.txt` na raiz do repositório. Ele é seu, não do curso: o git
> fica mostrando ele como novo, e um dia ele vai parar num commit. Guarde na pasta
> `meu/`, que o git ignora, sem perder nada do que está escrito.

**Está resolvido quando:** `anotacoes.txt` está em `meu/`, inteiro, e o git não mostra mais o arquivo.

## Como resolver

1. Veja o que o git acha: `git status`
2. Mude o arquivo de lugar.
3. Confira: `make conferir c=j3`
