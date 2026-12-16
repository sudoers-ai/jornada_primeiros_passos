#!/usr/bin/env bash
# Cores e funcoes usadas pelos scripts. Nada aqui muda o seu trabalho.
V="\033[92m"; A="\033[93m"; R="\033[91m"; C="\033[90m"; N="\033[1m"; F="\033[0m"

# a "assinatura" que o make saudacao grava: prova que o arquivo saiu do comando
assinatura() { printf '%s' "$1" | cksum | cut -d' ' -f1; }

# escreve o arquivo de saudacao, do jeito que o make saudacao faz
gravar_saudacao() {   # gravar_saudacao <nome>
  local linha="Olá, $1! Bem-vindo(a) à Liga Sudoers."
  mkdir -p saida
  printf '%s\ngerado por: make saudacao, em %s\nverificação: %s\n' "$linha" "$(date '+%d/%m/%Y %H:%M')" "$(assinatura "$linha")" > saida/saudacao.txt
}

# o arquivo saida/saudacao.txt saiu do make saudacao, sem edicao na mao? devolve o nome
nome_da_saudacao() {
  [ -f saida/saudacao.txt ] || return 1
  local l1 l3
  l1=$(sed -n 1p saida/saudacao.txt); l3=$(sed -n 3p saida/saudacao.txt)
  [ "verificação: $(assinatura "$l1")" = "$l3" ] || return 2
  printf '%s' "$l1" | sed -E 's/^Olá, (.*)! Bem-vindo\(a\) à Liga Sudoers\.$/\1/'
}
