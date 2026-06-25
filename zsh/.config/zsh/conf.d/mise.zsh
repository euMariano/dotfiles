# 1. Define where Go should install binaries globally
export GOPATH="$HOME/.local/share/go"
export GOBIN="$GOPATH/bin"

# 2. Add your global Go binaries to your PATH
export PATH="$GOBIN:$PATH"

# Se o mise estiver instalado, ativa o hook no shell
if (( $+commands[mise] )); then
    eval "$(mise activate zsh)"
fi

# 3. (Optional but Recommended) Enable mise shims 
export PATH="$HOME/.local/share/mise/shims:$PATH"
