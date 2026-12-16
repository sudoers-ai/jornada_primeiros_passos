# 🚨 Os chamados do dia a dia: como são feitos

> ⬅️ [README principal](../README.md)

Para quem mantém o repositório. O motor é `scripts/cenario.sh` (bash puro, o mesmo do
`jornada_dados`). Cada chamado é uma pasta com `chamado.md`, `dica1.md` a `dica3.md`, `abrir.sh`,
`desfazer.sh` e `conferir.sh`. As funções que eles usam: `passou`, `falhou`, `recusa`, `novo_repo` e
`commit_como` (um repositório de brinquedo em `chamados/`, com autores e datas fixos), `entregar` (o
arquivo de resposta) e `resposta` (o arquivo sem os comentários).

Regras:

* Os chamados de Git (`p1` em diante) trabalham num repositório próprio em `chamados/`. O repositório
  do curso nunca ganha commit: o **Atualizar** da Jornada (um `git pull`) continua funcionando.
* O `p1` e o `s2` sorteiam a resposta na abertura (o autor, o commit que quebra).
* Tudo se confere em menos de um segundo, sem Docker: é a disciplina para testar a Jornada de ponta a ponta.

Testar: `make testar-cenarios` (abre, reprova, pede as dicas e desfaz) e `make testar-cenarios s=PASTA`
(roda `PASTA/<c>.sh`, a solução, e confere que passa).
