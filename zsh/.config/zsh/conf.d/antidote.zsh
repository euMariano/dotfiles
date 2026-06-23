# Altere o caminho abaixo se o seu antidote foi instalado via Homebrew ou em outro local
ANTIDOTE_DIR="${HOME}/.local/share/antidote" 

# Garante a carga do Antidote
if [[ -d "$ANTIDOTE_DIR" ]]; then
    source "$ANTIDOTE_DIR/antidote.zsh"
    # Inicializa os plugins listados no plugins.txt
    antidote load "$ZDOTDIR/plugins.txt"
elif (( $+commands[brew] )); then
    # Se instalado via Homebrew (macOS/Linux)
    source $(brew --prefix)/opt/antidote/share/antidote/antidote.zsh
    antidote load "$ZDOTDIR/plugins.txt"
fi
