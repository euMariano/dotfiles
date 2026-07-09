export EDITOR="nvim" # Ou vim, nvim, code --wait, o que preferir
export LANG="pt_BR.UTF-8"

# Garante que o histórico do Zsh funcione bonito
export HISTFILE="$ZDOTDIR/.zsh_history"
export HISTSIZE=10000
export SAVEHIST=10000

# eval "$(uv generate-shell-completion zsh)"
# eval "$(uvx --generate-shell-completion zsh)"
export fpath=(~/.config/zsh/functions $fpath)
autoload -U compinit && compinit
