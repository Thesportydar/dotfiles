#!/usr/bin/env bash
# Instalador de dotfiles. Solo crea symlinks (y un archivo generado para kitty).
# No instala paquetes, no usa sudo, y deja respaldo de todo lo que reemplaza.
#
#   ./install.sh              perfil "full": tu maquina (Debian o macOS)
#   ./install.sh --vm         perfil "vm": bash, tmux, nvim, starship, snippets
#   ./install.sh --dry-run    muestra que haria, sin tocar nada
#   ./install.sh --uninstall  quita los symlinks y restaura los respaldos
#   (opciones combinables, por ej: --vm --dry-run)

set -euo pipefail

REPO="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROFILE=full
DRY=0
UNINSTALL=0
CONF="$HOME/.config/dotfiles"
MANIFEST="$CONF/manifest"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

for arg in "$@"; do
  case "$arg" in
    --vm)        PROFILE=vm ;;
    --dry-run)   DRY=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help)   sed -n '2,10p' "$0"; exit 0 ;;
    *) echo "Opcion desconocida: $arg" >&2; exit 2 ;;
  esac
done

case "$(uname -s)" in
  Darwin) OS=macos ;;
  Linux)  OS=linux ;;
  *) echo "Sistema no soportado: $(uname -s)" >&2; exit 1 ;;
esac

say() { printf '%s\n' "$*"; }
run() { if [ "$DRY" = 1 ]; then say "  [dry-run] $*"; else "$@"; fi; }

record() { # dest backup tipo(link|gen)
  [ "$DRY" = 1 ] && return
  mkdir -p "$CONF"
  printf '%s\t%s\t%s\n' "$1" "$2" "${3:-link}" >> "$MANIFEST"
}

link() { # origen-relativo-al-repo  destino
  local src="$REPO/$1" dest="$2" bk="-"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    say "  ok       $dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    bk="$BACKUP/${dest#"$HOME"/}"
    say "  respaldo $dest -> $bk"
    run mkdir -p "$(dirname "$bk")"
    run mv "$dest" "$bk"
  fi
  say "  enlace   $dest -> $1"
  run mkdir -p "$(dirname "$dest")"
  run ln -s "$src" "$dest"
  record "$dest" "$bk"
}

generate() { # plantilla-relativa  destino   (reemplaza @HOME@)
  local src="$REPO/$1" dest="$2" bk="-"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ -f "$dest" ] && [ ! -L "$dest" ] && [ "$(sed "s|@HOME@|$HOME|g" "$src")" = "$(cat "$dest")" ]; then
      say "  ok       $dest"
      return
    fi
    bk="$BACKUP/${dest#"$HOME"/}"
    say "  respaldo $dest -> $bk"
    run mkdir -p "$(dirname "$bk")"
    run mv "$dest" "$bk"
  fi
  say "  generado $dest (de $1)"
  run mkdir -p "$(dirname "$dest")"
  if [ "$DRY" = 0 ]; then sed "s|@HOME@|$HOME|g" "$src" > "$dest"; fi
  record "$dest" "$bk" gen
}

# ---------------------------------------------------------------- desinstalar
if [ "$UNINSTALL" = 1 ]; then
  [ -f "$MANIFEST" ] || { say "No hay manifiesto ($MANIFEST): nada que deshacer."; exit 0; }
  say "Deshaciendo segun $MANIFEST"
  # de abajo hacia arriba, asi se restaura lo mas viejo al final
  while IFS=$'\t' read -r dest bk kind; do
    if [ "${kind:-link}" = gen ]; then
      if [ -f "$dest" ] && [ ! -L "$dest" ]; then run rm "$dest"; say "  quitado   $dest (generado)"; fi
    elif [ -L "$dest" ] && case "$(readlink "$dest")" in "$REPO"/*) true ;; *) false ;; esac; then
      run rm "$dest"; say "  quitado   $dest"
    fi
    if [ "$bk" != "-" ] && [ -e "$bk" ]; then
      run mkdir -p "$(dirname "$dest")"; run mv "$bk" "$dest"; say "  restaurado $dest"
    fi
  done < <(if command -v tac >/dev/null 2>&1; then tac "$MANIFEST"; else tail -r "$MANIFEST"; fi)
  run rm -f "$MANIFEST"
  say "Listo. (~/.config/dotfiles/local.sh se conserva.)"
  exit 0
fi

# ------------------------------------------------------------------- instalar
say "Repo:    $REPO"
say "Sistema: $OS   Perfil: $PROFILE$([ "$DRY" = 1 ] && echo '   (dry-run)')"
say

say "Shell"
link bash/bashrc            "$HOME/.bashrc"
[ "$OS" = macos ] && [ "$PROFILE" = full ] && link bash/bash_profile "$HOME/.bash_profile"
link bash/shortcuts.txt     "$HOME/.snippets/shortcuts.txt"

say "Terminal y editor"
link tmux/tmux.conf         "$HOME/.tmux.conf"
link starship/starship.toml "$HOME/.config/starship.toml"
link nvim                   "$HOME/.config/nvim"

if [ "$PROFILE" = full ]; then
  say "Escritorio"
  link kitty/kitty.conf          "$HOME/.config/kitty/kitty.conf"
  link kitty/TokyoNight.conf     "$HOME/.config/kitty/TokyoNight.conf"
  link kitty/GruvBox_DarkHard.conf "$HOME/.config/kitty/GruvBox_DarkHard.conf"
  generate "kitty/os-$OS.conf.in" "$HOME/.config/kitty/os.conf"
  link neofetch/config.conf      "$HOME/.config/neofetch/config.conf"
  if [ "$OS" = macos ]; then
    say "Extras de macOS"
    link macos/.pre-commit-config.yaml "$HOME/.pre-commit-config.yaml"
    link macos/require-touch-id.sh     "$HOME/.local/bin/require-touch-id.sh"
    link macos/scrape.sh               "$HOME/.local/bin/scrape.sh"
  fi
fi

say "Configuracion propia de esta maquina"
if [ ! -e "$CONF/local.sh" ]; then
  say "  creado   $CONF/local.sh (de local/local.sh.example)"
  run mkdir -p "$CONF"
  run cp "$REPO/local/local.sh.example" "$CONF/local.sh"
else
  say "  ok       $CONF/local.sh (ya existe, no se toca)"
fi

# --------------------------------------------------------------- avisos finales
say
if [ "$DRY" = 0 ] && [ -d "$BACKUP" ]; then say "Respaldos en: $BACKUP"; fi
if command -v nvim >/dev/null 2>&1; then
  v="$(nvim --version | head -1 | sed -E 's/.*v([0-9]+\.[0-9]+).*/\1/')"
  case "$v" in
    0.[0-9]|0.10) say "AVISO: nvim $v; esta config necesita 0.11 o mas." ;;
  esac
else
  say "AVISO: nvim no esta instalado; la config de nvim queda enlazada pero sin usar."
fi
command -v starship >/dev/null 2>&1 || say "Nota: starship no esta instalado; el prompt usa uno simple."
say "Listo. Abri una shell nueva (o: source ~/.bashrc)."
