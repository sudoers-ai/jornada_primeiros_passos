#!/usr/bin/env bash
# make saudacao nome=Ana - grava saida/saudacao.txt
cd "$(dirname "$0")/.." && . scripts/comum.sh
nome="${1:-}"
if [ -z "$nome" ]; then echo -e "${R}❌ Falta o seu nome.${F} Rode: make saudacao nome=Ana   (com aspas se tiver espaço: nome=\"Ana Lima\")"; exit 1; fi
gravar_saudacao "$nome"
cat saida/saudacao.txt | head -1
echo -e "${V}✅ saida/saudacao.txt gravado.${F}"
