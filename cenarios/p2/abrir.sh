# p2: o ultimo commit quebra o frete
precisa_git
r=chamados/p2_site; novo_repo "$r"
printf 'Liga Store\nFrete: R$ 15,00\n' > "$r/index.txt"
commit_como "$r" "Davi Melo" 2026-11-03 "pagina inicial"
printf 'Promoção: 10%% no pix\n' >> "$r/index.txt"
commit_como "$r" "Davi Melo" 2026-11-06 "promoção do pix"
git -C "$r" rev-parse HEAD > "$ESTADO/p2.bom"
sed 's/Frete: R\$ 15,00/Frete: R$ {{erro_frete}}/' "$r/index.txt" > "$r/x" && mv "$r/x" "$r/index.txt"
commit_como "$r" "Gil Neves" 2026-11-10 "novo calculo de frete"
git -C "$r" rev-parse HEAD > "$ESTADO/p2.ruim"
