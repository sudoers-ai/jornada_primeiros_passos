**Dica 3: como resolver.** No terminal da disciplina, entre no repositório e comece o merge (se já
rodou o `git merge timeout`, pule essa linha):

```bash
cd chamados/s1_config
git merge timeout
cat config.txt
```

Junte as duas mudanças numa linha só, `servidor: timeout=30 cache=sim`, e apague os marcadores
(`<<<<<<<`, `=======`, `>>>>>>>`). Pode ser num editor (`nano config.txt`) ou regravando o arquivo
de uma vez; depois, o commit:

```bash
printf '# configuracao do servidor\nservidor: timeout=30 cache=sim\nlog: info\n' > config.txt
git add config.txt
git commit --no-edit
cd ../..
```

O `git commit --no-edit` usa a mensagem pronta do merge e só funciona com o merge em andamento. Se o
merge já terminou (o `git status` não fala mais em merge), use `git commit -m "sua mensagem"`.
Depois, `make conferir c=s1` (na Jornada, o botão **Conferir**).
