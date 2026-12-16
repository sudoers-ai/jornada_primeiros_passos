**Dica 3: como resolver.** Deixe a linha como `servidor: timeout=30 cache=sim`, sem os marcadores.
Depois: `git add config.txt` e `git commit --no-edit` (o `--no-edit` usa a mensagem pronta do merge e só funciona com o merge em andamento; se o merge já terminou, use `git commit -m "sua mensagem"`). Volte e rode `make conferir c=s1`.
