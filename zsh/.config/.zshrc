# Inicializa a completação do Zsh (essencial para velocidade e plugins)
autoload -Uz compinit && compinit

# Carrega modularmente todos os arquivos .zsh de dentro de conf.d
for file in "$ZDOTDIR/conf.d"/*.zsh; do
    source "$file"
done

# Limpa a variável para não sujar o ambiente
unset file
