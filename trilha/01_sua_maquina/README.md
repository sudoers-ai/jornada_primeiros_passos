# 1 · Instale a Jornada na sua máquina

> ⬅️ [README principal](../../README.md) · Etapa 1 de 5

## Por que esta etapa

O site da Jornada é a vitrine: lá você vê as jornadas, a Liga e o passo a passo de cada
disciplina, mas não roda nada. O laboratório de verdade, com os terminais, os containers e o
`make conferir`, roda na **sua máquina**. Nesta etapa você instala a Jornada com os seus
próprios comandos. É a primeira descida pela toca do coelho.

## Do que você precisa

`git` e `python3` (3.8 ou mais novo). As próximas disciplinas também usam `make` e Docker:
a Jornada confere e diz o que falta.

| Sistema | Como instalar |
|---|---|
| 🐧 Linux (Ubuntu) | `sudo apt update && sudo apt install -y git python3 make` |
| 🍎 Mac | `xcode-select --install` (traz `git`, `python3` e `make`) |
| 🪟 Windows | nada antes: o instalador do Passo a passo, no PowerShell, cuida do resto e diz o que fazer se faltar o WSL ou o Ubuntu |

## Usa Windows? O que é o WSL

O **WSL** é um Linux que roda dentro do Windows, instalado pelo próprio Windows (é o
`wsl --install -d Ubuntu` do Passo a passo). Ele não formata o computador, não apaga os seus arquivos e
não troca o seu Windows: o **Ubuntu** abre pelo menu Iniciar, como outro programa qualquer.

Dá para desinstalar depois ([como fazer, no site da Microsoft](https://learn.microsoft.com/pt-br/windows/wsl/basic-commands#unregister-or-uninstall-a-linux-distribution)).
Só saiba antes: ao remover o Ubuntu, vai junto o que você guardou **dentro dele**.

## Apareceu «command not found»?

Calma, nada quebrou: o terminal só não achou o que você pediu. Confira nesta ordem.

**1. Foi no lugar certo?** Olhe o começo da linha em que você digita:

- `PS C:\...>` é o **PowerShell**. Nele, em vez de «command not found», aparece que o termo
  «não é reconhecido» (em inglês, *is not recognized*). Abra o **Ubuntu** e digite lá. As
  exceções são o instalador do Windows e o comando `jornada`, que você digita onde instalou:
  pelo PowerShell, no PowerShell (não reconheceu? feche e abra o PowerShell); pelo Ubuntu, com
  `git clone` e `install.sh`, no **Ubuntu**.
- Algo como `ana@notebook:~$` é o **Ubuntu**: o lugar é esse.

**2. Está na pasta do curso?** Vale para os comandos `make`. Fora dela, a mensagem é outra:
`make: *** No rule to make target 'conferir'.  Stop.` Digite `pwd`: o endereço deve terminar em
`jornada_primeiros_passos`. Se instalou o curso pela Jornada, vá até ele com
`cd ~/jornada/jornada_primeiros_passos` (se baixou com `git clone`, é `cd ~/jornada_primeiros_passos`).
O terminal de dentro da disciplina já abre na pasta certa.

**3. O programa está instalado?** Digite o nome dele com `--version`, por exemplo
`make --version`. Apareceu um número de versão: está instalado. Se não estiver, o Ubuntu
costuma responder `Command 'make' not found, but can be installed with:` e mostrar embaixo o
comando que instala. Para `git`, `python3` e `make`, ele está na tabela acima.

**Continuou travado? Peça ajuda no grupo da Liga**, no WhatsApp. Mande de uma vez:

1. o comando que você digitou;
2. a mensagem completa que apareceu (copiada, ou uma foto da tela inteira);
3. o seu sistema: Windows, Mac ou Linux.

## Passo a passo

**1. Abra um terminal.** No Linux e no Mac, o Terminal. No Windows, o **PowerShell**.

### No Windows: os passos 2 e 3 são um instalador só

```powershell
irm https://raw.githubusercontent.com/sudoers-ai/jornada_app/main/install.ps1 -OutFile "$env:TEMP\jornada.ps1"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\jornada.ps1"
```

Saída esperada, no fim: **Jornada instalada.** Feche e abra o PowerShell e siga para o passo 4.
Se antes disso aparecer «Falta o Docker no Ubuntu», pode seguir: esta disciplina não usa Docker.

> **Se faltar o WSL ou o Ubuntu,** o script diz o que fazer e para. Abra o PowerShell **como
> administrador**, rode `wsl --install -d Ubuntu`, reinicie o computador, abra o **Ubuntu** pelo menu
> Iniciar, crie o usuário e a senha que ele pede e rode de novo os dois comandos acima.

### No Ubuntu e no Mac: os passos 2 e 3

**2. Baixe a Jornada com o git:**

```bash
git clone https://github.com/sudoers-ai/jornada_app.git ~/.local/share/jornada
```

Saída esperada: `Cloning into '…/.local/share/jornada'...` e nenhum erro.

> **Se deu errado:** "git: command not found" quer dizer que falta o `git` (veja a tabela acima).
> "already exists and is not an empty directory" quer dizer que a Jornada já foi baixada: siga para o passo 3.

**3. Instale:**

```bash
bash ~/.local/share/jornada/install.sh
```

Saída esperada: **Jornada instalada.** e a linha que diz como abrir. O script não usa `sudo`
e pode rodar de novo quantas vezes precisar: rodar de novo atualiza a Jornada.

> **Se deu errado:** "falta instalar git" ou "falta instalar python3" diz o que instalar.

### Em todos os sistemas

**4. Abra a Jornada** (no Windows, onde você instalou: no PowerShell, onde também vale o atalho
**Jornada** da área de trabalho, ou no Ubuntu):

```bash
jornada
```

O navegador abre sozinho. Se não abrir, copie o endereço que aparece no terminal, inteiro.
Deixe esse terminal aberto enquanto estuda: `Ctrl+C` encerra a Jornada.

> **Se deu errado:** "jornada: command not found" quer dizer que o terminal ainda não conhece o
> comando. Feche e abra o terminal, ou rode `~/.local/bin/jornada`. No PowerShell aparece que
> `jornada` não é reconhecido: se instalou pelo PowerShell, feche e abra; se instalou pelo Ubuntu,
> digite no **Ubuntu**.

**5. Instale esta disciplina pela sua Jornada.** Na tela inicial, no **Mapa da Jornada**, ache
**Primeiros passos na Jornada** (o primeiro curso, com **Comece aqui**), clique em **Instalar** e
depois em **Abrir**. Daqui em diante, você
segue este mesmo roteiro dentro da sua Jornada, com o terminal ao lado.

## Antes de seguir

No terminal da disciplina, dentro da sua Jornada:

```bash
make conferir e=1
```

Saída esperada: **✅ Etapa 1 conferida**: o comando `jornada` responde, a Jornada veio do
`git clone` e já abriu na sua máquina. Na Jornada, o **Conferir** da tela **Meu trabalho** roda
este mesmo comando.

> 🛡️ Quem é da Liga Sudoers ganha a insígnia **Base própria** quando esta etapa é conferida.

---

# ➡️ Continue em [trilha/02_a_jornada/README.md](../02_a_jornada/README.md)
