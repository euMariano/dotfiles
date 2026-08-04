# Inicializa o Antidote (Gerenciador de Plugins)
autoload -Uz compinit
compinit

source "$ZDOTDIR/antidote/antidote.zsh"
antidote load "$ZDOTDIR/plugins.txt" "$ZDOTDIR/plugins.zsh"

# Carrega todos os scripts dentro de conf.d automaticamente
if [ -d "$ZDOTDIR/conf.d" ]; then
    for config_file in "$ZDOTDIR/conf.d"/*.zsh; do
        source "$config_file"
    done
fi

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
