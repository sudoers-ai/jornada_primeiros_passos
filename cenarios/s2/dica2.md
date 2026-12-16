**Dica 2: o que fazer.** O `git bisect` divide a história ao meio a cada passo: você diz se aquele
commit é bom (`good`) ou ruim (`bad`), e em uns 6 passos ele acha o primeiro ruim. E ele pode até rodar
o teste sozinho: `git bisect run ./teste.sh`.
