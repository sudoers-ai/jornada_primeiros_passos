# s1: dois ramos mudam a mesma linha
precisa_git
r=chamados/s1_config; novo_repo "$r"
printf '# configuracao do servidor\nservidor: timeout=10 cache=nao\nlog: info\n' > "$r/config.txt"
commit_como "$r" "Fabio Rocha" 2026-11-02 "configuracao inicial"
git -C "$r" branch timeout
sed 's/cache=nao/cache=sim/' "$r/config.txt" > "$r/x" && mv "$r/x" "$r/config.txt"
commit_como "$r" "Fabio Rocha" 2026-11-04 "liga o cache"
git -C "$r" checkout -q timeout
sed 's/timeout=10/timeout=30/' "$r/config.txt" > "$r/x" && mv "$r/x" "$r/config.txt"
commit_como "$r" "Hugo Alves" 2026-11-05 "timeout de 30 segundos"
git -C "$r" checkout -q main
git -C "$r" rev-parse timeout > "$ESTADO/s1.timeout"
