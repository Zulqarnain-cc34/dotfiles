# Changelog

Notable changes to this repo, one entry per day — a simpler, human variant of [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), no categories or semver.
The detailed record lives in the git commit messages — see `git log` when you need that.

## [2026-12-12] — system-setup doc, first-install coverage

- Documented the system-level tweaks this setup leans on (audio server, OOM watchdog, zram, GPU workaround, fallback kernel, udev rules, essential services, group memberships, Xorg keyboard configs, SSD TRIM, pacman mirrorlist, GRUB theme) in **docs/system-setup.md**.
- Added a step to **docs/INSTALL.md** for cloning the `local/` assets repo and running its `setup.sh`, which symlinks GTK/SDDM themes, wallpapers and `.configResources` into place.
- Added a step to **docs/INSTALL.md** for the `chsh -s /bin/zsh` that makes zsh the login shell — the configs here are all for zsh but fresh Arch defaults to bash.
- Dropped the redundant `docs/secrets.md` and its references in **validate.sh**, **SECURITY.md**, **README.md** and **INSTALL.md** — the gitleaks checks and `bootstrap-secrets.sh` are the actual protection, the doc only duplicated them.
- Tracked **gtk-3.0/settings.ini** and symlinked it through `setup.sh`, so the GTK theme/icon/cursor preferences are reproduced on a fresh install instead of being a standalone file on disk.

## [2026-12-03] — CPU temperature in the bar

- Added the CPU temperature to the **dwm** bar and **polybar**, turning red when it runs hot, plus a do-not-disturb button on the **dwm** bar.

## [2026-12-02] — rofi-books library

- Added the cover photos of my real-world book library to **rofi-books**.

## [2026-12-01] — dwm switch, CLAUDE.md trim

- Switched from **bspwm** to **dwm**, with **dwmblocks** in place of **polybar** for the bar, all its keys in one file, and its own login session.
- Switched the **Neovim** statusline to evil-lualine v2.
- Trimmed **CLAUDE.md** down to the rules that matter.

## [2026-11-30] — CLAUDE.md rules, transclr fix

- Audited **CLAUDE.md** again and added rules for a few gaps in the Git workflow.
- Fixed **transclr** skipping finished torrents that had an error.
- Audited the system scripts in **bash_scripts**.

## [2026-11-29] — yazi and zsh plugins updated

- **yazi** plugins updated after the first time they were added.
- **zsh** plugins like **zsh-autosuggestions** and **zsh-syntax-highlighting** had to be updated.
- **nvim** plugins updated using **lazy.nvim** using the lazy update.

## [2026-11-28] — README updation for bash_scripts

- A section of folder structure in the **README** in **bash_scripts** was removed as it was redundant and i did not like the style of the section.

## [2026-11-27] — xset repeat-rate fix

- Found and fixed the **xset** keyboard repeat-rate bug for real: system upgrades were resetting it, so **Xorg** now holds the rate itself and the old watcher is gone.

## [2026-11-24] — xset diagnostics, network scripts removal

- The **xset** keyboard repeat-rate bug came back — added real diagnostic logging to nail it for good.
- Removed the broken **network/** scripts from **bash_scripts/**.
- Stopped **setup.sh** from running as root by accident.
- Added two **CLAUDE.md** Git rules: issue linking and verify-before-close.

## [2026-11-23] — bash_scripts reorg, CLAUDE.md template

- Reorganized **bash_scripts/** into categories, removed over a dozen dead or duplicate scripts, added a syntax sweep to **validate.sh**, and fully audited every script in **files/**, **media/**, **launchers/**, and **web/**.
- Added a reusable **CLAUDE.md** template for new solo projects.

## [2026-11-21] — Niri setup removal, Git workflow rules

- Removed **niri**, **waybar**, **gammastep**, and **fish** entirely — dormant, unmaintained components whose bugs had gone unnoticed for lack of real use.
- Fixed a dead lock binding in **polybar**'s powermenu and removed a stale duplicate script with the same bug.
- Fixed the **xset** keyboard repeat-rate bug — event-driven self-heal; recurred on 2026-11-24, see that entry.
- Researched and rewrote **CLAUDE.md**'s Git rules — GitHub Flow, PR scope, squash-merging, **Conventional Commits**, and comment conventions.
- Fixed a typo'd directory name in **qutebrowser** that silently disabled its Greasemonkey scripts.

## [2026-11-20] — sddm theme, dunst fix

- Stopped **dunst** from silently pausing notifications during the **csakura** idle screensaver.
- Added **sddm** theme tracking and activated the sugar-candy theme.
- Gave **setup.sh** sudo-aware linking for system files outside `$HOME`.
- Small fixes: **bspwm**/**redshift** cleanup, **clipmenud** dedup, **vivid** theme.
- Expanded **fonts** install coverage and added a **packages** v3 snapshot plus a snapshot script.

## [2026-11-19] — dunst theming, polybar OSD, fastfetch/bspwm fixes

- Gave **dunst** a real visual overhaul: a personalized theme, OSD notifications, a do-not-disturb toggle, and clickable action buttons.
- Rewired **polybar**'s volume and brightness controls to work with the new OSD, fixing a stale permission bug along the way.
- Rewrote **CLAUDE.md** for clarity, tightening the wording throughout.
- Fixed **fastfetch**'s package-count render blocking.
- Added a **bspwm** keyboard repeat-rate watchdog to monitor a bug.

## [2026-11-18] — fastfetch theme, newsboat audit

- Gave **fastfetch** a brand new look — sections, colors, icons, a proper font, a working package count, and a second color theme.
- Did a full **newsboat** audit and fixed what was broken (notifications, bookmarking, a few dead feeds).
- Added a **csakura** feature: the screensaver now dismisses on mouse movement too, not just a keypress.
- Set up a proper **GitHub workflow**: `develop`/`main` branches, and automatic account switching between profiles.

## [2026-11-16] — csakura build-on-setup, small reliability fixes

- Made **csakura** build itself from source during setup instead of shipping a committed binary.
- A batch of small reliability fixes: **csakura**'s idle timeout, **lf**'s preview columns, **fastfetch**'s package count, and more robust **polybar**/wallpaper restarts.

## [2026-11-15] — Light maintenance

- Updated **Neovim**'s plugin lockfile, refreshed the **polybar** demo image, and cleaned up a few unused aliases.

## [2026-11-14] — csakura screensaver, desktop-stack modernization

- Added the **csakura** cherry-blossom screensaver as a brand new feature.
- Reworked the main **README**'s credits into a proper avatar grid after a full attribution audit.
- Modernized **bspwm**, **sxhkd**, **picom**, **polybar**, **dunst**, and **rofi** — fixed deprecated config options and cleared out dead files across the board.
- Fixed image-preview bugs in **alacritty** and **kitty**.

## [2026-11-13] — yazi/lf docs finished, full Neovim modernization

- Finished the **yazi** and **lf** documentation, with more real bugs found and fixed along the way (archive handling, bulk rename, dead keybindings).
- Did a full **Neovim** modernization: native LSP, Tree-sitter on the main branch, a cleaned-up plugin list, and a rewritten README.

## [2026-11-12] — Security hardening, deep yazi/lf/ranger audit

- Hardened repo security: stopped tracking a secret, removed a committed binary, and locked down the setup script.
- Did a deep audit of **yazi**, **lf**, and **ranger** — fixed real bugs in archive handling and keybindings, switched image previews to **kitty**, and wired up several plugins.

## [2026-11-11] — Documentation overhaul

- Wrote proper **README**s for almost every tool in the repo, with logos and hero headers.

## [2026-11-09] — First modernization push

- Fixed broken shell and file-manager tools, cleaned up the **X11** stack, modernized **Neovim**, and added install docs/infrastructure.

## [2026-05-23] — Niri (Wayland) added, security foundations

- Added **niri** as an optional second, Wayland session next to **bspwm** — with **waybar** as its status bar and **gammastep** for night color.
- Per-workspace random wallpapers that switch automatically via **niri**'s own IPC.
- Laid the foundation for the repo's security practices: secret bootstrapping, config validation, and secrets scanning.

## [2026-05-15] — Config tracking expanded, project docs added

*This changelog starts here — the earliest entry on record.*

- Started tracking a few more config files (**newsboat**, **transmission**, **inputrc**, **twitch notifier**) and added project documentation.

## Notes

- **Day-to-day tweaks** (colors, plugins, keybinds): use `git log` — no need to log every commit here.
- **Log here when:** setup/install flow changes, secrets policy changes, breaking sxhkd/README behavior
