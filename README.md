# 🧭 Liga Sudoers — Primeiros passos na Jornada

> 🗺️ **Na Jornada, este curso é «A tela preta que dá medo».** O treino antes de tudo: instalar a Jornada na sua máquina, o terminal, o make e o Git do dia a dia, em 5 etapas e 9 chamados curtos. Não precisa de Docker.
> Veja onde ele fica no [Mapa da Jornada](https://sudoers-ai.github.io/#/mapa/jornada_primeiros_passos) e [como a Jornada funciona](https://sudoers-ai.github.io/#/como).

> A Liga Sudoers recebe você no time de dados. Antes das disciplinas de verdade, um treino
> curto, **sem Docker**: usar a Jornada, o terminal, o `make` e o mínimo de Git que todas
> as outras disciplinas pressupõem.

## 🎯 O que você vai aprender

* Instalar a **Jornada** na sua máquina, com os seus próprios comandos.
* Usar a **Jornada**: o roteiro, o terminal, os comandos e a tela **Meu trabalho**.
* O **Git** do dia a dia: `clone`, `status`, `diff`, `add`, `commit`, `push`, `restore`, `log`, ramos e `merge`.
* Por que todo comando é um `make`, e como passar um **campo** para ele.
* Como funciona um **chamado**: o pedido, as dicas e o `make conferir`.

## ✅ Pré-requisitos

Só quatro coisas. Nada de Docker nesta disciplina.

| O quê | Para quê | Como conferir |
|---|---|---|
| `git` | baixar e atualizar o repositório | `git --version` |
| `make` | rodar os comandos | `make --version` |
| `bash` | o terminal | já vem no Linux, no Mac e no WSL |
| `python3` (3.8 ou mais novo) | a Jornada, a tela onde você estuda | `python3 --version` |

### 🪟 Estou no Windows

A disciplina roda no **Ubuntu do WSL2**. A Jornada você instala e abre pelo PowerShell, como no
passo 1 de «Começando em 5 minutos»: o instalador põe `git`, `make` e `python3` no Ubuntu. Se
baixar este repositório pelo terminal, use o do **Ubuntu** e a pasta `~/jornada`, e
não `/mnt/c`: lá tudo fica lento.

### 🐧 Estou no Linux ou no Mac

Linux: `sudo apt install -y git make python3`. Mac: `xcode-select --install` instala os três.

## ▶️ Começando em 5 minutos

**1. Instale a Jornada na sua máquina,** com os seus próprios comandos. O site da Jornada só
mostra; o laboratório roda na sua máquina.

No **Windows**, no PowerShell:

```powershell
irm https://raw.githubusercontent.com/sudoers-ai/jornada_app/main/install.ps1 -OutFile "$env:TEMP\jornada.ps1"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\jornada.ps1"
```

No **Ubuntu** ou no **Mac**, no terminal:

```bash
git clone https://github.com/sudoers-ai/jornada_app.git ~/.local/share/jornada
bash ~/.local/share/jornada/install.sh
```

**Depois, abra a Jornada:**

* instalou pelo PowerShell: feche o PowerShell, abra de novo e digite `jornada` (ou use o
  atalho **Jornada** da área de trabalho);
* instalou pelo Ubuntu ou no Mac: digite `jornada` ali mesmo. Se aparecer «command not found»,
  digite `~/.local/bin/jornada`.

A Jornada abre no navegador. Deixe essa janela do terminal aberta.

O passo a passo, e o que fazer se algo faltar, está na [etapa 1](./trilha/01_sua_maquina/README.md).

**2. Baixe este repositório.** Na sua Jornada, clique em **Instalar** em **Primeiros passos na
Jornada** e depois em **Abrir**. Prefere o terminal, em vez do clique? Abra outra janela (no
Windows, o **Ubuntu**, pelo menu Iniciar, e não o PowerShell) e digite, uma linha de cada vez:

```bash
mkdir -p ~/jornada
cd ~/jornada
git clone https://github.com/sudoers-ai/jornada_primeiros_passos.git
cd jornada_primeiros_passos
```

É a mesma pasta do botão **Instalar**, então a Jornada reconhece a cópia. Se ela já estiver aberta, recarregue a página.

Já baixou em outra pasta e ainda não clicou em **Instalar**? No terminal, crie a pasta com `mkdir -p ~/jornada`, mova o curso com `mv ~/jornada_primeiros_passos ~/jornada/` (se você baixou em outro lugar, troque `~/jornada_primeiros_passos` por ele) e recarregue a página. Se já clicou, peça ajuda na Recepção da Liga antes de mover.

**3. Veja os comandos:** digite `make ajuda` no terminal da disciplina, dentro da Jornada, ou na
janela do passo 2 (no Windows, o **Ubuntu**). Saída esperada: a lista, começando por `make ajuda`.

> **Se deu errado:** "make: command not found" quer dizer que falta o `make` (veja os pré-requisitos).

**4. Siga a trilha**, uma etapa por vez.

## 🗺️ A trilha

| Etapa | O que você faz | Conferir |
|---|---|---|
| [1 · Instale a Jornada na sua máquina](./trilha/01_sua_maquina/README.md) | `git clone`, `install.sh` e o comando `jornada` | `make conferir e=1` |
| [2 · A Jornada e o terminal](./trilha/02_a_jornada/README.md) | roda o primeiro comando e confere o terreno | `make conferir e=2` |
| [3 · Git: o repositório é do curso, o trabalho é seu](./trilha/03_git/README.md) | `status`, `log` e a pasta `meu/` | `make conferir e=3` |
| [4 · Comandos com campos](./trilha/04_comandos/README.md) | um comando que pede o seu nome | `make conferir e=4` |
| [5 · O seu repositório: status, diff, commit e push](./trilha/05_seu_repositorio/README.md) | cria um repositório, faz commits e envia com push | `make conferir e=5` |

Para a entrega contar, clique em **Conferir** no app da Jornada. O `make conferir` no terminal serve para você ver o que falta.

## 🧭 Onde eu parei? Fiz certo?

* `make status`: as etapas feitas, os chamados e o próximo passo.
* `make conferir e=N`: confere a etapa N, item por item. A última linha diz o que falta.

> **Opcional — conferir na imagem da Liga.** As outras disciplinas rodam numa imagem
> pronta da Liga. Esta roda direto na sua máquina, porque o **Git** é a lição. Mesmo
> assim, se você tiver o Docker, `make conferir-liga` roda a conferência dos chamados
> dentro da imagem `liga-linux` da Liga, sem mexer na sua máquina.

## 🚨 Chamados do dia a dia

Depois da trilha, os chamados: alguém da Liga pede algo, e o problema aparece **na sua pasta**.
São 9, em três níveis, e juntos são um minicurso de Git:

| | Chamado | O que você treina |
|---|---|---|
| 🟢 `j1` | O arquivo de boas-vindas sumiu | `git status` e `git restore` |
| 🟢 `j2` | A saudação está com o nome errado | um comando com campo |
| 🟢 `j3` | Tem um arquivo seu no lugar errado | o `.gitignore` e a pasta `meu/` |
| 🟡 `p1` | Quem mudou o horário da reunião? | `git log -p` e `git log -S` |
| 🟡 `p2` | Uma mudança quebrou o site | `git revert` (e por que não `reset`) |
| 🟡 `p3` | Corrija num ramo, não na principal | `git switch -c` e `git commit` |
| 🔴 `s1` | Dois ramos mexeram na mesma linha | `git merge` com conflito |
| 🔴 `s2` | Desde quando o teste falha? | `git bisect` |
| 🔴 `s3` | O .gitignore não funciona | `git rm --cached` |

| Comando | O que faz |
|---|---|
| `make cenarios` | lista os chamados: abertos, resolvidos e as dicas vistas |
| `make cenario c=j1` | abre o chamado `j1`: cria o problema e mostra o pedido |
| `make dica c=j1` | a próxima dica (são 3: onde olhar, o que fazer, como resolver) |
| `make conferir c=j1` | resolveu? |
| `make cenario c=0` | desfaz os chamados abertos (os seus arquivos ficam; ao abrir de novo, o que você mudou fica guardado, como em `chamados/p2_site.anterior`) |

Do `p1` em diante, cada chamado cria um repositório pequeno em `chamados/`, só dele: você
treina à vontade sem mexer no repositório do curso.

> Quem é da Liga Sudoers (Os escolhidos) abre os chamados pela **Jornada**, na tela
> **Meu trabalho**. Lá o chamado tem relógio, cada dica mostra o custo antes de abrir e
> cada chamado resolvido vale tokens de conhecimento da Liga.

> 👥 **Ainda não é da Liga?** Primeiro, faça o seu cadastro em [Entrar na Liga](https://sudoers-ai.github.io/#/entrar):
> você recebe o seu certificado de aluno. Depois, entre no grupo da Liga no WhatsApp, o
> [chat do Cogno](https://chat.whatsapp.com/H4YLXAEe17L5ZasNJ1jmXf), copie a mensagem do seu certificado, inteira,
> e cole no grupo ou no privado do Oráculo.
> No grupo, o Cogno responde com um link: toque nele e envie a mensagem pronta. No privado, ele responde direto.
> Nos dois casos, o código de abertura (começa com `OS-`) chega no seu privado.
> No app da Jornada, faça o cadastro com o mesmo e-mail e abra **Meu trabalho** neste curso. Cole o código de
> abertura no campo **Código do Cogno** e clique em **Colar**. No fim, clique em **Entregar**, depois em
> **Copiar a chave**, e cole essa chave de entrega no grupo da Liga, e não no privado do Oráculo.
> O Cogno pode fazer uma pergunta: segure a mensagem dele, toque em **Responder** e mande só a letra. Depois ele
> devolve o crédito (começa com `CREDITO-`): copie a mensagem inteira e cole no mesmo campo **Código do Cogno**.
> É pelo Cogno que você entra na Liga e acompanha a sua jornada.

Para quem mantém o repositório: [como os chamados são feitos](./cenarios/README.md).

## 🧰 Comandos do dia a dia

| Comando | O que faz |
|---|---|
| `make ajuda` | lista todos os comandos |
| `make verificar` | confere git, make e bash |
| `make status` | onde eu parei? |
| `make conferir e=N` | fiz certo? |
| `make saudacao nome=Ana` | grava a sua saudação |
| `make limpar` | **apaga** o seu trabalho, para recomeçar do zero |

<!-- videos:inicio apoio -->
## 📚 Material de apoio

Cortes rápidos sobre como o computador guarda o dado, do bit ao zettabyte.

**Bits, bytes e escala do dado**

- [Entenda como funciona o sistema numérico binário para computadores](https://www.youtube.com/shorts/HOSOjOKmuDo)
- [Sistema Hexadecimal  Entenda como funciona e suas aplicações](https://www.youtube.com/shorts/1warxpRVLe8)
- [Como o sistema operacional agrupa os bytes em blocos   Dados e Estruturas de Dados](https://www.youtube.com/shorts/t5ynF5pY3To)
- [Do KB ao Zettabyte: a Escala do Armazenamento de Dados Explicada](https://www.youtube.com/shorts/SkqrVaauJ2I)
- [O aumento exponencial dos Zettabytes  O que isso significa para o futuro](https://www.youtube.com/shorts/KCPpmbrZh3Q)
<!-- videos:fim apoio -->

<!-- videos:inicio aprofundar -->
## Para aprofundar

Aulas e artigos mais longos, para quem quer ir além da trilha.

**O ambiente das próximas disciplinas**

- [Aula 03 -  Rodando Docker](https://www.youtube.com/watch?v=JjW6LEd0ExM)
- [Aula 03 -  Iniciando New game](https://www.youtube.com/watch?v=3qxYuwKE2FQ)

**Terminal e Linux**

- [Linux (2.14) - Comandos para o dia a dia](https://www.youtube.com/watch?v=dazW1_hesoU)

**Git no dia a dia**

- [Aula 02  - Usando o repositório Git](https://www.youtube.com/watch?v=wpVAiUiqTFQ)

**O dado e o momento atual**

- [Dados e o momento atual](https://medium.com/@aquino.vale/dados-e-o-momento-atual-bd043bff50b0) — artigo
- [Capítulo 3: O Grão, o Dado e a Máquina — A Nova Cadeia Produtiva Digital](https://medium.com/@aquino.vale/cap%C3%ADtulo-3-o-gr%C3%A3o-o-dado-e-a-m%C3%A1quina-a-nova-cadeia-produtiva-digital-8bac3aab6705) — artigo
- [Engenharia de Dados e sua importância nos dias atuais](https://medium.com/@aquino.vale/engenharia-de-dados-e-sua-import%C3%A2ncia-nos-dias-atuais-8a614d8c9302) — artigo

**A história da informação**

- [A Energia da Informação: Da Caverna à Inteligência Artificial](https://medium.com/@aquino.vale/a-energia-da-informa%C3%A7%C3%A3o-da-caverna-%C3%A0-intelig%C3%AAncia-artificial-f2936de1a975) — artigo
- [Capítulo 1: A Energia da Informação e o Alvorecer da Linguagem](https://medium.com/@aquino.vale/cap%C3%ADtulo-1-a-energia-da-informa%C3%A7%C3%A3o-e-o-alvorecer-da-linguagem-7da25ad2c771) — artigo
<!-- videos:fim aprofundar -->

---

# ➡️ Comece em [trilha/01_sua_maquina/README.md](./trilha/01_sua_maquina/README.md)
