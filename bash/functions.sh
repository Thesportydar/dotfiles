# Funciones compartidas. Cada una verifica sus dependencias al usarse.

# Buscar y ejecutar snippets con fzf. Formato de cada linea: "nombre | comando".
# Lee dos archivos: el compartido del repo (~/.snippets/shortcuts.txt) y el privado de esta
# maquina (~/.config/dotfiles/snippets.local.txt, no versionado: VPN, FTP, hosts, etc.).
snippet-fzf() {
  local shared=~/.snippets/shortcuts.txt
  local private=~/.config/dotfiles/snippets.local.txt
  if [[ ! -f "$shared" && ! -f "$private" ]]; then
    echo "Error: no hay archivos de snippets ($shared, $private)"
    return 1
  fi
  command -v fzf >/dev/null 2>&1 || { echo "fzf no esta instalado"; return 1; }

  local line
  line=$(cat "$shared" "$private" 2>/dev/null \
    | fzf --prompt="⚡ Snippet > " --delimiter=' *\| *' --with-nth=1)
  [[ -z $line ]] && return

  local cmd="${line#*| }"
  eval "$cmd"
}

# Agrega un snippet PRIVADO (a esta maquina). Para uno compartido, editar bash/shortcuts.txt en el repo.
add-snippet() {
  if [[ $# -lt 2 ]]; then
    echo "Uso: add-snippet <nombre> <comando>"
    return 1
  fi
  mkdir -p ~/.config/dotfiles
  printf '%s | %s\n' "$1" "$2" >> ~/.config/dotfiles/snippets.local.txt
}

# Lenguaje natural -> comando de shell. Modelo y SO se ajustan en bash/os/*.sh o en local.sh
function /ai() {
  local prompt="$*"
  if [[ -z "$prompt" ]]; then
    echo "Uso: /ai <lo-que-queres-hacer>"
    return 1
  fi
  command -v llm >/dev/null 2>&1 || { echo "llm no esta instalado"; return 1; }

  # shellcheck disable=SC2086
  llm prompt -m "${AI_MODEL:-gemini-flash-lite-latest}" ${AI_LLM_ARGS:-} \
    -s "Sos un traductor estricto de lenguaje natural a comandos de bash para ${AI_OS_NAME:-Linux}.
Devolve UNICAMENTE el comando ejecutable.
Prohibido usar markdown, prohibido usar backticks, prohibido dar explicaciones.
Si el pedido es ambiguo o peligroso, responde con: echo 'Comando no seguro o ambiguo'" \
    "$prompt" | tr -d '\r'
}

# Variables de entorno que usa un proyecto Python (para armar un .env)
envvars() {
  rg -oN '(os\.(getenv|environ\.get)|env\.(str|int|bool|float|list|dict))\(\s*["'\'']([A-Za-z_][A-Za-z0-9_]*)["'\'']|os\.environ\[\s*["'\'']([A-Za-z_][A-Za-z0-9_]*)["'\'']\s*\]' "${@:-.}" \
    | sed -E 's/.*["'\'']([A-Za-z_][A-Za-z0-9_]*)["'\''].*/\1=/' \
    | sort -u
}

# Correr un comando con las variables de un archivo .env: withenv .env comando args
withenv() (
  set -a
  source "$1"
  shift
  exec "$@"
)

bw_unlock() {
  command -v bw >/dev/null 2>&1 || { echo "bw no esta instalado"; return 1; }
  local session
  session=$(bw unlock --raw) || return
  export BW_SESSION="$session"
  echo "Vault desbloqueado."
}

awsl() {
  local profile="${1:-dev-admin}"
  local region="${2:-us-east-1}"
  export AWS_PROFILE="$profile"
  export AWS_DEFAULT_REGION="$region"
  echo "Perfil AWS configurado: $AWS_PROFILE, Region: $AWS_DEFAULT_REGION"
  aws sso login --profile "$AWS_PROFILE" \
    && echo "Login exitoso en AWS SSO para el perfil $AWS_PROFILE" \
    || echo "Error al iniciar sesion en AWS SSO"
}
