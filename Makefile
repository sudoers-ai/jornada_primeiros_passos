# ==========================================================================
# Primeiros passos na Jornada - atalhos
#
#   make ajuda      lista tudo
#
# Cada alvo e um botao na aba Comandos da Jornada. Os scripts estao em scripts/.
# ==========================================================================
.DEFAULT_GOAL := ajuda
SHELL := /bin/bash

# A familia de imagens da Liga (so para a conferencia OPCIONAL em container;
# a disciplina roda direto na sua maquina). Vem do liga.versao.
FAMILIA    := $(shell sed -n 's/^FAMILIA=//p' liga.versao 2>/dev/null)
LIGA_LINUX := ghcr.io/sudoers-ai/liga-linux:$(FAMILIA)

.PHONY: guarda-apagar ajuda verificar status conferir saudacao limpar cenario dica cenarios testar-cenarios testar-dicas \
        conferir-liga testar-etapas testar-reabrir testar-docs testar-sem-solucao testar-com-solucao

ajuda:       ## mostra esta ajuda
	@echo ""
	@echo "  Primeiros passos na Jornada"
	@echo "  ---------------------------------------------------------------"
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36mmake %-16s\033[0m %s\n", $$1, $$2}'
	@echo ""

# ------------------------------------------------------------------ trilha
verificar:   ## confere git, make e bash (etapa 2)
	@bash scripts/verificar.sh

status:      ## onde eu parei? as etapas e os chamados
	@bash scripts/status.sh

conferir:    ## fiz certo? uma etapa (make conferir e=1) ou um chamado (make conferir c=j1)
	@if [ -n "$(c)" ]; then bash scripts/cenario.sh conferir "$(c)"; else bash scripts/conferir.sh $(e); fi

saudacao:    ## grava a sua saudacao em saida/saudacao.txt (make saudacao nome=Ana)
	@bash scripts/saudacao.sh "$(nome)"

limpar:      ## APAGA o seu trabalho (saida/, meu/ e chamados/) para recomecar do zero
	@bash scripts/cenario.sh abrir 0 >/dev/null; rm -rf saida meu chamados .cenarios
	@echo "  Pronto: a pasta voltou a ser so a do curso. Recomece pela etapa 2."

# ---------------------------------------------------------- chamados do dia a dia
cenario:     ## abre um chamado do dia a dia (make cenario c=j1); c=0 desfaz os abertos
	@test -n "$(c)" || (echo "uso: make cenario c=j1   (c=0 desfaz os abertos; a lista: make cenarios)" && exit 1)
	@bash scripts/cenario.sh abrir "$(c)"

dica:        ## a proxima dica de um chamado (make dica c=j1)
	@test -n "$(c)" || (echo "uso: make dica c=j1" && exit 1)
	@bash scripts/cenario.sh dica "$(c)"

cenarios:    ## os chamados do dia a dia: abertos, resolvidos e as dicas vistas
	@bash scripts/cenario.sh listar

testar-cenarios: ## (manutencao) abre, reprova e desfaz cada chamado; s=PASTA testa tambem as solucoes
	@bash scripts/testar_cenarios.sh $(s)

testar-dicas: ## (manutencao) segue a dica 3 de cada chamado ao pe da letra, numa copia, e confere (c=s1 so um)
	@bash scripts/testar_dicas.sh $(c)

# ---------------------------------------------------------- conferir na imagem da Liga
conferir-liga: ## (opcional) confere os chamados na imagem liga-linux da Liga (precisa de Docker; a sua maquina nao muda)
	@command -v docker >/dev/null 2>&1 || { echo "  Docker nao encontrado. Esta disciplina roda direto na sua maquina (git, make e bash); rodar na imagem da Liga e so uma opcao."; exit 1; }
	@git rev-parse --git-dir >/dev/null 2>&1 || { echo "  Esta pasta não é um repositório git (git clone): preciso do git para fazer a cópia da conferência."; exit 1; }
	@echo "  Conferindo os chamados em $(LIGA_LINUX) (numa cópia; o que é seu não é tocado)..."
	@set -e; t=$$(mktemp -d); trap 'rm -rf "$$t"' EXIT; \
	  git archive HEAD | tar -x -C "$$t"; \
	  docker run --rm --memory=1g --user "$$(id -u):$$(id -g)" -e HOME=/tmp -v "$$t":/curso -w /curso $(LIGA_LINUX) \
	    bash -lc 'git config --global --add safe.directory /curso && git init -q -b main && git add -A && git -c user.name=conferir -c user.email=conferir@localhost commit -q -m copia && bash scripts/testar_cenarios.sh'

# -------------------------------------------------------- provas (publico/privado)
testar-etapas: ## (manutencao) as etapas da trilha reprovam numa copia sem nada feito
	@bash scripts/testar_etapas.sh

testar-reabrir: ## (manutencao) abrir um chamado de novo nao perde o que e do aluno, numa copia
	@bash scripts/testar_reabrir.sh

testar-docs: ## (manutencao) sentinela: a familia fixada, sem latest, e os links do README
	@bash scripts/testar_docs.sh

# Guarda: a prova publica apaga e refaz o seu trabalho (chamados/ e .cenarios/) para testar do zero.
# So roda no CI (CI=true) ou com SIM=1; sem isso explica e sai sem apagar nada.
guarda-apagar:
	@if [ "$${CI:-}" = "true" ] || [ "$(SIM)" = "1" ]; then exit 0; fi; \
	  echo "Esta prova apaga e refaz chamados/ e .cenarios/."; \
	  echo "Nada foi apagado. Rode só numa cópia de teste, com SIM=1 (make testar-sem-solucao SIM=1)."; \
	  exit 1

testar-sem-solucao: guarda-apagar ## (prova publica) etapas e chamados reprovam sem nada feito + docs
	@$(MAKE) --no-print-directory testar-etapas
	@bash scripts/testar_cenarios.sh
	@$(MAKE) --no-print-directory testar-reabrir
	@$(MAKE) --no-print-directory testar-docs

testar-com-solucao: ## (prova privada) aplica as solucoes: aprovam (SOLUCOES=<pasta das solucoes>)
	@test -n "$(SOLUCOES)" || (echo "uso: make testar-com-solucao SOLUCOES=<pasta das solucoes>" && exit 1)
	@test -d "$(SOLUCOES)" || { echo "A pasta de soluções não existe: $(SOLUCOES)"; exit 1; }
	@bash scripts/testar_cenarios.sh "$(SOLUCOES)"
