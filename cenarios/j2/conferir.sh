# j2: a saudacao saiu do make saudacao, com outro nome
nome=$(nome_da_saudacao); r=$?
if [ $r = 1 ]; then falhou "saida/saudacao.txt sumiu: gere de novo pelo comando"
elif [ $r = 2 ]; then falhou "saida/saudacao.txt foi editado na mão (a verificação não bate): gere pelo comando"
elif [ "$nome" = "Fulano de Tal" ] || [ -z "$nome" ]; then falhou "a saudação ainda é para Fulano de Tal"
else passou "a saudação saiu do comando, para $nome"; fi
