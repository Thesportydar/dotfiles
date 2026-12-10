# Especifico de macOS.

export BASH_SILENCE_DEPRECATION_WARNING=1

# Homebrew
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"

# ls con color (BSD)
alias ls='ls -G'
alias ll='ls -lah'

# Alias que solo tienen sentido en macOS
command -v gawk >/dev/null 2>&1 && alias awk='gawk'
alias zip='zip -x "*.DS_Store" -x "*__MACOSX*" -x "*.AppleDouble*"'

# Autocompletado de Homebrew
[ -r /opt/homebrew/etc/profile.d/bash_completion.sh ] && . /opt/homebrew/etc/profile.d/bash_completion.sh

# nvm instalado con brew
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[ -s /opt/homebrew/opt/nvm/nvm.sh ] && . /opt/homebrew/opt/nvm/nvm.sh
[ -s /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm ] && . /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"

# Python: uv maneja interpretes; `python` de uso diario sale del venv general.
# No se define VIRTUAL_ENV a proposito, para que `uv run` no avise de venvs distintos.
[ -d "$HOME/.venvs/main/bin" ] && export PATH="$HOME/.venvs/main/bin:$PATH"

# Certificados SSL (bundle de Homebrew)
if [ -f /opt/homebrew/etc/ca-certificates/cert.pem ]; then
  export SSL_CERT_FILE=/opt/homebrew/etc/ca-certificates/cert.pem
  export REQUESTS_CA_BUNDLE="$SSL_CERT_FILE"
fi

# Binarios de formulas "keg-only" (solo si estan instaladas)
for _p in openjdk@21 postgresql@17 libpq mysql-client@8.0; do
  [ -d "/opt/homebrew/opt/$_p/bin" ] && export PATH="/opt/homebrew/opt/$_p/bin:$PATH"
done
unset _p

# Otros
[ -d "$HOME/.antigravity/antigravity/bin" ] && export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
[ -f "$HOME/.local/share/bob/env/env.sh" ] && . "$HOME/.local/share/bob/env/env.sh"

# Para /ai
export AI_MODEL="${AI_MODEL:-gpt-5.6-luna}"
export AI_LLM_ARGS="${AI_LLM_ARGS:---no-stream}"
export AI_OS_NAME="${AI_OS_NAME:-macOS}"
