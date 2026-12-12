# Installation

Full walkthrough. For the condensed version see the main [README](../README.md#-installation).

## Prerequisites

- **Arch Linux** (or an Arch-based distro)
- A **Nerd Font** — the config expects `ttf-jetbrains-mono-nerd` and `ttf-iosevka-nerd`
- `git`, `base-devel`, and an AUR helper (`yay`) for a few packages

## 1. Clone

```bash
git clone https://github.com/Zulqarnain-cc34/dotfiles.git ~/etc/linuxConfig/dotfiles_v2
cd ~/etc/linuxConfig/dotfiles_v2
chmod +x setup.sh scripts/*.sh
```

## 2. Clone the local assets repo

Larger asset bundles (GTK themes, SDDM themes, wallpapers, GRUB themes) live in a separate [`local`](https://github.com/Zulqarnain-cc34/local) repo — kept outside this one by design, since dotfiles should only contain dotfiles. Clone it next to this repo and run its `setup.sh`:

```bash
git clone https://github.com/Zulqarnain-cc34/local.git ~/etc/linuxConfig/local
~/etc/linuxConfig/local/setup.sh
```

The `setup.sh` symlinks the asset directories into their standard locations (`~/.local/share/themes`, `~/.local/share/sddm`, `~/Pictures/Wallpapers`, `~/etc/.configResources`) only where the target doesn't already exist, so it's safe to re-run. The GRUB theme is a separate install — see [`docs/system-setup.md`](system-setup.md) § 12.

## 3. Install packages

Pick what you need from the newest snapshot under [`packages/`](../packages/) (`vN/`): `pacman-packages.txt` lists repo packages, `yay-packages.txt` the AUR ones. Install them with `pacman` and `yay`.

## 4. Change login shell to zsh

Fresh Arch defaults to bash, but every shell config here is for zsh. Switch after step 3 has installed `zsh`:

```bash
chsh -s /bin/zsh
```

Log out and back in for it to take effect.

## 5. Bootstrap secrets

```bash
./scripts/bootstrap-secrets.sh
```

Copies gitignored `.example` templates into their real paths (`.gitconfig`, the rofi ribbon colour theme, `transmission-daemon/settings.json`) if they don't already exist. Run this *before* step 6 so the real files exist to be linked. Details: [`docs/secrets.md`](secrets.md).

## 6. Symlink configs

```bash
./setup.sh --backup
```

Flags:

| Flag | Effect |
|---|---|
| *(none)* | Link only where the target doesn't already exist |
| `--backup` | Copy existing targets to `~/.dotfiles_backup/<timestamp>/` first |
| `--force` | Remove and replace existing targets — use with care |
| `--dry-run` | Print what would happen; touches nothing |
| `--check` | Report per-target drift (ok / missing / wrong); touches nothing |

Firefox is **not** symlinked by this script — see [`docs/firefox.md`](firefox.md) for why and how to apply its theme instead.

`.gitconfig` is copied, not linked, and only when `~/.gitconfig` doesn't exist yet, so edits you make there are never overwritten (`--force` and `--backup` don't apply to it). Keeping git's own config outside the repo also lets tools that upload the working tree, like a cloud code review, run.

## 7. Enable hooks and validate

```bash
git config core.hooksPath .githooks
./scripts/validate.sh
```

`validate.sh` runs a fast sanity pass (secret-path check + staged gitleaks scan) by default. `--history` scans full git history (slow); `--full` scans the whole working tree (~60s).

## 8. Neovim plugins

```bash
nvim +Lazy sync +qa
```

Syncs the lazy.nvim plugin set on first run so the editor isn't doing it mid-session later.

## 9. System-level tweaks

A few things live outside `$HOME` — audio server, memory watchdog, swap, kernel cmdline. See [`docs/system-setup.md`](system-setup.md).
