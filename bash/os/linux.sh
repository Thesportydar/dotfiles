# Especifico de Linux (Debian y derivadas, y VMs genericas).

# ls con color
if [ -x /usr/bin/dircolors ]; then
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
fi
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'

# apt solo en sistemas Debian
[ -f /etc/debian_version ] && alias update='sudo apt update && sudo apt upgrade'

# Autocompletado
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[ -d "$PYENV_ROOT/bin" ] && export PATH="$PYENV_ROOT/bin:$PATH"
command -v pyenv >/dev/null 2>&1 && eval "$(pyenv init - bash)"

# uv / herramientas instaladas en ~/.local/bin
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# Para /ai
export AI_MODEL="${AI_MODEL:-gemini-flash-lite-latest}"
export AI_OS_NAME="${AI_OS_NAME:-Debian}"
