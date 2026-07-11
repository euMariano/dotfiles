setopt SHARE_HISTORY          # Compartilha o histórico entre abas do terminal
setopt HIST_IGNORE_ALL_DUPS   # Não salva comandos duplicados no histórico
setopt HIST_REDUCE_BLANKS     # Remove espaços em branco desnecessários dos comandos
setopt AUTO_CD                # Se você digitar o caminho de uma pasta, ele dá 'cd' automático


set -o vi

# Configura o menu de completação visual (usa as setas para navegar)
zstyle ':completion:*' menu select

# Usa as cores do seu 'ls' também no menu de completação
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Agrupa as completações por categoria (Comandos, Arquivos, Aliases...)
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'

export PATH="$HOME/.local/bin:$PATH"
