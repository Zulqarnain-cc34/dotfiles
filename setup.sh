#!/usr/bin/env bash
# Symlink dotfiles into ~/.config and $HOME.
#
# Usage:
#   ./setup.sh              Link only where target does not exist
#   ./setup.sh --backup     Backup existing targets before linking
#   ./setup.sh --force      Replace existing files/dirs/symlinks
#   ./setup.sh --backup --force
#   ./setup.sh --dry-run    Show what would happen; touch nothing
#   ./setup.sh --check      Report drift (ok / missing / wrong) for every target; touch nothing
#   ./setup.sh --allow-root Run as root anyway (only to set up root's own home on purpose)
#
# Firefox: not symlinked — see docs/firefox.md
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP=0
FORCE=0
DRYRUN=0
CHECK=0
ALLOW_ROOT=0

for arg in "$@"; do
    case "$arg" in
        --backup)     BACKUP=1 ;;
        --force)      FORCE=1 ;;
        --dry-run)    DRYRUN=1 ;;
        --check)      CHECK=1 ;;
        --allow-root) ALLOW_ROOT=1 ;;
        -h|--help)
            cat <<'EOF'
Usage: ./setup.sh [--backup] [--force] [--dry-run] [--check] [--allow-root]

  --backup      Copy existing targets to ~/.dotfiles_backup/<timestamp>/ first
  --force       Remove and replace existing targets (use with care)
  --dry-run     Print what would happen; create, back up, or remove nothing
  --check       Report per-target status (ok / drift / missing); touch nothing
  --allow-root  Run as root anyway -- only to set up root's own home on purpose

After setup:
  git config core.hooksPath .githooks
  ./scripts/validate.sh
EOF
            exit 0
            ;;
        *) echo "Unknown option: $arg (try --help)" >&2; exit 1 ;;
    esac
done

# Run this as yourself, never as root -- it elevates internally with sudo
# only for the specific lines that actually need it (link_file_sudo).
# Running the whole script with `sudo ./setup.sh` instead changes $HOME to
# /root for everything, silently symlinking the entire dotfiles tree into
# root's home instead of yours. --allow-root exists only for setting up
# root's own home deliberately.
if [[ "${EUID:-$(id -u)}" -eq 0 && "$ALLOW_ROOT" -ne 1 ]]; then
    echo "Don't run this as root (sudo ./setup.sh) -- it changes \$HOME to /root" >&2
    echo "for the whole script, not just the parts that need sudo. Run it as" >&2
    echo "yourself instead: ./setup.sh" >&2
    echo "(To set up root's own home on purpose: --allow-root)" >&2
    exit 1
fi

backup_target() {
    local dest=$1
    [[ "$BACKUP" -eq 0 || ! -e "$dest" ]] && return 0
    local dir="$HOME/.dotfiles_backup/$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$dir"
    cp -a "$dest" "$dir/"
    echo "  backed up: $dest -> $dir/"
}

link_path() {
    local src=$1 dest=$2
    if [[ -L "$src" ]] && [[ ! -e "$src" ]]; then
        echo "  ERROR: broken symlink in repo: $src (restore real file, e.g. git show HEAD~1:zsh/.zshrc)" >&2
        return 1
    fi
    if [[ ! -e "$src" ]]; then
        echo "  skip (missing in repo): $src"
        return 0
    fi

    local already_linked=0
    [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]] && already_linked=1

    if [[ "$CHECK" -eq 1 ]]; then
        if [[ "$already_linked" -eq 1 ]]; then
            echo "  ok: $dest"
        elif [[ -e "$dest" || -L "$dest" ]]; then
            echo "  drift: $dest exists but is not linked to $src"
        else
            echo "  missing: $dest"
        fi
        return 0
    fi

    if [[ "$already_linked" -eq 1 ]]; then
        [[ "$DRYRUN" -eq 1 ]] && echo "  ok (already linked): $dest"
        return 0
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        if [[ "$FORCE" -eq 1 ]]; then
            if [[ "$DRYRUN" -eq 1 ]]; then
                echo "  would back up + replace: $dest"
                return 0
            fi
            backup_target "$dest"
            rm -rf "$dest"
        else
            echo "  skip (exists): $dest"
            return 0
        fi
    fi

    if [[ "$DRYRUN" -eq 1 ]]; then
        echo "  would link: $dest -> $src"
        return 0
    fi

    mkdir -p "$(dirname "$dest")"
    ln -sfn "$src" "$dest"
    echo "  linked: $dest -> $src"
}

link_dir()  { link_path "$ROOT/$1" "$2"; }
link_file() { link_path "$ROOT/$1" "$2"; }

# Same as link_path, but for the handful of targets outside $HOME (e.g.
# /etc/sddm.conf) that need root to create/replace. Only the actual
# create/remove calls use sudo -- the read-only checks above (-e, -L,
# readlink) don't need it, and --dry-run/--check never touch sudo at all.
link_path_sudo() {
    local src=$1 dest=$2
    if [[ -L "$src" ]] && [[ ! -e "$src" ]]; then
        echo "  ERROR: broken symlink in repo: $src (restore real file, e.g. git show HEAD~1:zsh/.zshrc)" >&2
        return 1
    fi
    if [[ ! -e "$src" ]]; then
        echo "  skip (missing in repo): $src"
        return 0
    fi

    local already_linked=0
    [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]] && already_linked=1

    if [[ "$CHECK" -eq 1 ]]; then
        if [[ "$already_linked" -eq 1 ]]; then
            echo "  ok: $dest"
        elif [[ -e "$dest" || -L "$dest" ]]; then
            echo "  drift: $dest exists but is not linked to $src"
        else
            echo "  missing: $dest"
        fi
        return 0
    fi

    if [[ "$already_linked" -eq 1 ]]; then
        [[ "$DRYRUN" -eq 1 ]] && echo "  ok (already linked): $dest"
        return 0
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        if [[ "$FORCE" -eq 1 ]]; then
            if [[ "$DRYRUN" -eq 1 ]]; then
                echo "  would back up + replace (sudo): $dest"
                return 0
            fi
            backup_target "$dest"
            sudo rm -rf "$dest"
        else
            echo "  skip (exists): $dest"
            return 0
        fi
    fi

    if [[ "$DRYRUN" -eq 1 ]]; then
        echo "  would link (sudo): $dest -> $src"
        return 0
    fi

    sudo mkdir -p "$(dirname "$dest")"
    sudo ln -sfn "$src" "$dest"
    echo "  linked (sudo): $dest -> $src"
}

link_file_sudo() { link_path_sudo "$ROOT/$1" "$2"; }

echo "==> Repository: $ROOT"
[[ "$DRYRUN" -eq 1 ]] && echo "==> --dry-run: nothing below will be created, backed up, or removed"
[[ "$CHECK" -eq 1 ]] && echo "==> --check: reporting status only; nothing will be touched"

if [[ "$DRYRUN" -eq 1 || "$CHECK" -eq 1 ]]; then
    echo "  (skip: bootstrap-secrets.sh does not run in --dry-run/--check mode)"
elif [[ -x "$ROOT/scripts/bootstrap-secrets.sh" ]]; then
    "$ROOT/scripts/bootstrap-secrets.sh"
else
    echo "  (bootstrap-secrets.sh not found — skipping)"
fi

echo "==> Directories -> ~/.config and \$HOME"
link_dir redshift              "$HOME/.config/redshift"
link_dir polybar              "$HOME/.config/polybar"
link_dir newsboat             "$HOME/.newsboat"
link_dir transmission-daemon  "$HOME/.config/transmission-daemon"
link_dir rofi                 "$HOME/.config/rofi"
link_dir urlscan              "$HOME/.config/urlscan"
link_dir urlview              "$HOME/.config/urlview"
link_dir surfraw              "$HOME/.config/surfraw"
link_dir ytfzf                "$HOME/.config/ytfzf"
link_dir .w3m                 "$HOME/.w3m"
link_dir .aliases             "$HOME/.aliases"
[[ "$DRYRUN" -eq 0 && "$CHECK" -eq 0 ]] && mkdir -p "$HOME/bin"
link_dir bash_scripts         "$HOME/bin/bash_scripts"
# BOOKDIR ($HOME/Documents/Books, set in .profile/zsh/.zshenv) must exist for
# rofi/launchers/rofi-books to work -- it just cd's into it with no fallback.
[[ "$DRYRUN" -eq 0 && "$CHECK" -eq 0 ]] && mkdir -p "$HOME/Documents/Books"
# csakura screensaver binary is built from source, not committed (the repo keeps no
# binaries). Build it now so the bash_scripts/csakura symlink resolves.
if [[ "$DRYRUN" -eq 0 && "$CHECK" -eq 0 && -x "$ROOT/csakura/build.sh" ]]; then
    "$ROOT/csakura/build.sh" || echo "  skip: csakura build failed (needs base-devel: cc + make + ncurses)"
fi
link_dir ranger               "$HOME/.config/ranger"
link_dir mutt                 "$HOME/.config/mutt"
link_dir Kvantum              "$HOME/.config/Kvantum"
link_dir lf                   "$HOME/.config/lf"
link_dir mpv                  "$HOME/.config/mpv"
link_dir .mutt                "$HOME/.mutt"
link_dir dunst                "$HOME/.config/dunst"
link_dir alacritty            "$HOME/.config/alacritty"
link_dir nvim                 "$HOME/.config/nvim"
link_dir zsh                  "$HOME/.config/zsh"
link_dir conky                "$HOME/.config/conky"
link_dir bspwm                "$HOME/.config/bspwm"
# dwm and its status bar feeder are built from source at pinned commits, not committed.
if [[ "$DRYRUN" -eq 0 && "$CHECK" -eq 0 && -x "$ROOT/dwm/build.sh" ]]; then
    "$ROOT/dwm/build.sh" || echo "  skip: dwm build failed (needs git + base-devel: cc + make + libxft + libxinerama)"
fi
if [[ "$DRYRUN" -eq 0 && "$CHECK" -eq 0 && -x "$ROOT/dwmblocks/build.sh" ]]; then
    "$ROOT/dwmblocks/build.sh" || echo "  skip: dwmblocks build failed (needs git + base-devel + libxcb)"
fi
link_dir sxhkd                "$HOME/.config/sxhkd"
link_dir qutebrowser          "$HOME/.config/qutebrowser"
link_dir zathura              "$HOME/.config/zathura"
link_dir mpd                  "$HOME/.config/mpd"
link_dir ncmpcpp              "$HOME/.config/ncmpcpp"
link_dir vivid                "$HOME/.config/vivid"
link_dir imv                  "$HOME/.config/imv"
link_dir kitty                "$HOME/.config/kitty"
if [[ "$DRYRUN" -eq 1 || "$CHECK" -eq 1 ]]; then
    echo "  (skip: kitty/scripts/link-font-size.sh does not run in --dry-run/--check mode)"
elif [[ -x "$ROOT/kitty/scripts/link-font-size.sh" ]]; then
    "$ROOT/kitty/scripts/link-font-size.sh"
fi
# kitty (and fastfetch's nerd-font icons) need SauceCodePro Nerd Font. It is not
# committed (no binaries in the repo), so fetch it now if it is missing.
if [[ "$DRYRUN" -eq 0 && "$CHECK" -eq 0 && -x "$ROOT/fonts/install.sh" ]]; then
    "$ROOT/fonts/install.sh" || echo "  skip: font install failed (needs curl + unzip + fontconfig)"
fi
link_dir yazi                 "$HOME/.config/yazi"
link_dir fastfetch            "$HOME/.config/fastfetch"

echo "==> Files"
link_file mimeapps.list       "$HOME/.config/mimeapps.list"
link_file starship.toml       "$HOME/.config/starship.toml"
link_file .bashrc             "$HOME/.bashrc"
link_file .bash_profile       "$HOME/.bash_profile"
link_file .Xresources         "$HOME/.Xresources"
link_file .tmux.conf          "$HOME/.tmux.conf"
link_file .profile            "$HOME/.profile"
link_file .zshenv            "$HOME/.zshenv"
link_file .inputrc            "$HOME/.inputrc"
link_file picom.conf          "$HOME/.config/picom.conf"
link_file gtk-3.0/settings.ini "$HOME/.config/gtk-3.0/settings.ini"
link_file systemd/user/autorandr.service "$HOME/.config/systemd/user/autorandr.service"
link_file autorandr/postswitch "$HOME/.config/autorandr/postswitch"
link_file .xprofile           "$HOME/.xprofile"
link_file .dir_colors         "$HOME/.dir_colors"
link_file .wgetrc             "$HOME/.wgetrc"

# .gitconfig is gitignored, so it's copied rather than linked: a ~/.gitconfig
# that points into the repo puts git's own config inside the working tree, and
# tools that ship the tree elsewhere (cloud review) refuse to run. Only copied
# when ~/.gitconfig doesn't exist yet, so edits made there are never overwritten.
if [[ -e "$HOME/.gitconfig" && ! -L "$HOME/.gitconfig" ]]; then
    [[ "$DRYRUN" -eq 1 || "$CHECK" -eq 1 ]] && echo "  ok: $HOME/.gitconfig"
elif [[ ! -f "$ROOT/.gitconfig" ]]; then
    echo "  skip: .gitconfig (copy .gitconfig.example to .gitconfig if needed)"
elif [[ "$CHECK" -eq 1 ]]; then
    echo "  missing: $HOME/.gitconfig"
elif [[ "$DRYRUN" -eq 1 ]]; then
    echo "  would copy: .gitconfig -> $HOME/.gitconfig"
else
    cp --remove-destination "$ROOT/.gitconfig" "$HOME/.gitconfig"
    echo "  copied: .gitconfig -> $HOME/.gitconfig"
fi

# zsh/.zshrc is included via link_dir zsh -> ~/.config/zsh (must be a real file in repo,
# not a symlink — link_file here would create a self-referential zsh/.zshrc)

echo "==> System files (root required)"
link_file_sudo sddm/sddm.conf "/etc/sddm.conf"
link_file_sudo systemd/40-monitor-hotplug.rules "/etc/udev/rules.d/40-monitor-hotplug.rules"
link_file_sudo xorg/10-keyboard-repeat.conf "/etc/X11/xorg.conf.d/10-keyboard-repeat.conf"
link_file_sudo pacman/clean-cache.hook "/etc/pacman.d/hooks/clean-cache.hook"
# Without a built dwm the login screen would offer a session that exits at once.
if [[ -x "$ROOT/dwm/dwm" || "$DRYRUN" -eq 1 || "$CHECK" -eq 1 ]]; then
    link_file_sudo dwm/dwm-session "/usr/local/bin/dwm-session"
    link_file_sudo dwm/dwm.desktop "/usr/share/xsessions/dwm.desktop"
else
    echo "  skip: dwm session (dwm/dwm isn't built)"
fi

if [[ "$DRYRUN" -eq 1 ]]; then
    echo "==> Dry run complete — nothing was changed"
elif [[ "$CHECK" -eq 1 ]]; then
    echo "==> Check complete — nothing was changed"
else
    echo "==> Done"
    echo "  Firefox: see docs/firefox.md (not managed by setup.sh)"
    echo "  Optional: git config core.hooksPath .githooks"
fi
