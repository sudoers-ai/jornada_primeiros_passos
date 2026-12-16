# 4 · O seu repositório: status, diff, commit e push

> ⬅️ [Etapa 4](../04_comandos/README.md) · [README principal](../../README.md) · Etapa 5 de 5

## Por que esta etapa

Até aqui, você usou o git para ler: o estado da cópia e a história do curso. No dia a dia, você
também escreve. Cria um repositório, muda um arquivo, confere o que mudou, guarda a mudança num
commit e envia para um remoto, como o GitHub. É o ciclo que você vai repetir em todo projeto:

**status → diff → add → commit → push**

Tudo acontece em `meu/meu-repo`, dentro da sua pasta `meu/`: o repositório do curso nem vê.

## Passo a passo

**1. Diga ao git quem é você.** É uma vez por máquina. Confira primeiro:

```bash
git config user.name
git config user.email
```

Se as duas linhas mostram o seu nome e o seu e-mail, pule para o passo 2. Se não, troque pelo seu:

```bash
git config --global user.name "Seu Nome"
git config --global user.email "voce@email.com"
```

Se você tem conta no GitHub, use o e-mail dela: é por ele que o GitHub mostra que o commit é seu.

**2. Crie o repositório:**

```bash
mkdir -p meu/meu-repo
cd meu/meu-repo
git init -b main
git status
```

Saída esperada: **On branch main** e **No commits yet**. O `git init` criou a pasta escondida
`.git`: é ali que o git guarda a história.

> **Se deu errado:** um erro com `-b` quer dizer que o seu git é antigo (antes da versão 2.28). Rode
> só `git init` e, depois do primeiro commit do passo 3, `git branch -M main`.

**3. O primeiro commit:**

```bash
echo "# Minhas notas da Jornada" > notas.md
git status
```

O `notas.md` aparece em **Untracked files**: o git viu o arquivo, mas ainda não acompanha.

```bash
git add notas.md
git status
```

Agora ele está em **Changes to be committed**: o `add` separou o arquivo para o próximo commit.

```bash
git commit -m "Começa as minhas notas"
git log --oneline
```

Uma linha: o seu primeiro commit, com o código curto (o hash) e a mensagem.

**4. Mude, confira e guarde:**

```bash
echo "- Hoje aprendi git status, diff e commit." >> notas.md
git status
git diff
```

O `status` diz que **notas.md** foi modificado. O `diff` mostra **o que** mudou: a linha nova
aparece com `+` na frente. Confira o diff antes de todo commit: é ali que você pega o que não
queria mandar.

```bash
git add notas.md
git commit -m "Anota o que aprendi"
git log --oneline
```

Agora são dois commits, o mais novo em cima.

**5. Envie com push.** O push manda os seus commits para um repositório remoto, que normalmente
fica no GitHub. Para treinar sem conta, crie um remoto aqui mesmo, ao lado:

```bash
git init --bare ../nuvem.git
git remote add origin ../nuvem.git
git push -u origin main
git status
```

Saída esperada: **Your branch is up to date with 'origin/main'**. O remoto tem os mesmos commits
que você. O `-u` liga o seu `main` ao do remoto: da próxima vez, basta `git push`.

> **Se deu errado:** "src refspec main does not match any" quer dizer que ainda não há commit, ou
> que o ramo tem outro nome. Veja com `git branch`.

**6. Volte para a pasta da disciplina:**

```bash
cd ../..
```

O `pwd` tem que terminar em `jornada_primeiros_passos`.

### No GitHub de verdade (opcional)

Tem conta no GitHub? O ciclo é o mesmo; só muda o endereço do remoto.

1. No github.com, clique em **New repository**, dê o nome `meu-repo` e crie **sem** README.
2. Acrescente o GitHub como um segundo remoto e envie:

```bash
cd meu/meu-repo
git remote add github https://github.com/SEU_USUARIO/meu-repo.git
git push github main
cd ../..
```

O GitHub pede login, e a senha da conta não serve: use um token (Settings → Developer settings →
Personal access tokens) ou o GitHub CLI (`gh auth login`). O `make conferir` olha só o
`origin`, o remoto do passo 5.

## Antes de seguir

```bash
make conferir e=5
make status
```

O `make status` deve terminar com **🏁 Trilha concluída**.

---

# ➡️ Agora, os chamados: volte ao [README principal](../../README.md#-chamados-do-dia-a-dia) e abra o `j1`
