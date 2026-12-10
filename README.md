# dotfiles

Un solo repo para macOS, Debian (PC personal) y VMs ajenas.
`install.sh` solo crea symlinks: no instala paquetes, no usa sudo y respalda todo lo que reemplaza.

## Instalar

```bash
git clone <url> ~/dotfiles && cd ~/dotfiles

./install.sh --dry-run        # ver que haria, sin tocar nada
./install.sh                  # perfil full (macOS o Debian)
./install.sh --vm             # perfil vm, para maquinas ajenas
./install.sh --uninstall      # deshacer y restaurar lo respaldado
```

| Perfil | Instala |
|---|---|
| `full` | bash, tmux, nvim, starship, snippets, kitty, neofetch (y extras de macOS) |
| `vm` | bash, tmux, nvim, starship, snippets |

Lo reemplazado se mueve a `~/.dotfiles-backup/<fecha>/` y `--uninstall` lo restaura.
El instalador es idempotente: correrlo dos veces no cambia nada.

## Como esta organizado

```
bash/
  bashrc          compartido; carga lo demas segun el sistema
  bash_profile    solo macOS (en Linux alcanza con ~/.profile)
  aliases.sh      alias comunes
  functions.sh    funciones comunes (snippet-fzf, /ai, withenv, awsl...)
  os/linux.sh     lo propio de Linux
  os/macos.sh     lo propio de macOS (brew, rutas, etc.)
  shortcuts.txt   snippets para snippet-fzf
tmux/  starship/  nvim/  neofetch/
kitty/
  kitty.conf          base compartida
  os-*.conf.in        ajustes por SO; el instalador genera ~/.config/kitty/os.conf
macos/            extras que solo van en Mac
local/            plantilla de la config propia de cada maquina
```

## Lo propio de cada maquina

Secretos, endpoints y rutas absolutas **no se versionan**. Van en
`~/.config/dotfiles/local.sh`, que el instalador crea la primera vez a partir de
`local/local.sh.example` y nunca vuelve a tocar.

## Entorno propio de cada maquina

- `~/.shell-env` (opcional, no versionado): se carga al principio del bashrc, incluso en shells no interactivas (`ssh vm comando`), antes de detectar
  herramientas. Pensado para el PATH de nix, micromamba o `~/bin` (es lo que usan las VMs).
- `~/.config/dotfiles/local.sh`: alias, variables, init de micromamba, secretos.
- `~/.config/dotfiles/snippets.local.txt`: snippets privados (VPN, FTP, hosts).

## Convenciones

- Todo lo opcional en bash se guarda con `command -v`, `-d` o `-f`: si falta la herramienta, se saltea sin error.
- Lo que depende del sistema va en `bash/os/` o en `kitty/os-*.conf.in`, no con condicionales sueltas.
- Tema de nvim: `tokyonight` por defecto; se cambia con `NVIM_THEME=onedark`.

## Requisitos

- bash y git. Opcionales: starship, fzf, fastfetch, tmux.
- nvim 0.11 o superior para la config de nvim (el instalador avisa si no).
