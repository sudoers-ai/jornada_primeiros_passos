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
* Abrir de novo refaz o problema. Antes, o motor guarda o que o aluno mudou (commits, ramos e arquivos)
  em `chamados/<pasta>.anterior`, depois `.anterior2`..., nunca por cima de outra cópia. Se a cópia
  falhar, nada é apagado.
* O `p1` e o `s2` sorteiam a resposta na abertura (o autor, o commit que quebra).
* Tudo se confere em menos de um segundo, sem Docker: é a disciplina para testar a Jornada de ponta a ponta.

Testar: `make testar-cenarios` (abre, reprova, pede as dicas e desfaz) e `make testar-cenarios s=PASTA`

A dica 3 é a receita: blocos `bash` que, colados no terminal da disciplina, resolvem o chamado (com o `cd` até a pasta do chamado e a volta). `make testar-dicas` segue cada uma ao pé da letra numa cópia e confere. Onde o aluno troca algo na mão, use os marcadores que o teste conhece: `Nome Sobrenome` (p1) e `a1b2c3d` (s2).
(roda `PASTA/<c>.sh`, a solução, e confere que passa).
