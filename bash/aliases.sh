# Alias compartidos. Los dependientes del SO viven en bash/os/*.sh.
# Los que tienen endpoints o rutas propias van en ~/.config/dotfiles/local.sh.

alias ..='cd ..'
alias ...='cd ../..'
alias la='ls -A'
alias l='ls -CF'
alias gs='git status'
alias glog='git log --oneline --graph --decorate'

command -v rg >/dev/null 2>&1 && alias ge='rg "[\p{Emoji}--\p{Ascii}]"'
[ -x "$HOME/.venvs/main/bin/python" ] && alias mpip='uv pip install --python ~/.venvs/main/bin/python'
