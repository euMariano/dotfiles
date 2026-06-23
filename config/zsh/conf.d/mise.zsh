# Se o mise estiver instalado, ativa o hook no shell
if (( $+commands[mise] )); then
    eval "$(mise activate zsh)"
fi
