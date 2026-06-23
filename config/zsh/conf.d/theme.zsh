# Inicializa o prompt do Starship
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi
