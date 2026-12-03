<div align="center">
  <h1>dwm</h1>
  <p><em>The dynamic window manager from suckless, built from <code>dwm-flexipatch</code>.</em></p>
  <a href="https://github.com/bakkeby/dwm-flexipatch"><img src="https://img.shields.io/badge/upstream-bakkeby%2Fdwm--flexipatch-1a1b26?style=flat-square&logo=github&logoColor=white" alt="upstream"></a>
  <a href="https://github.com/bakkeby/dwm-flexipatch/stargazers"><img src="https://img.shields.io/github/stars/bakkeby/dwm-flexipatch?style=flat-square&color=ffce63&labelColor=1a1b26" alt="stars"></a>
  <img src="https://img.shields.io/badge/license-MIT-7aa2f7?style=flat-square&labelColor=1a1b26" alt="license">
  <br><br>
  <img src="../assets/dwm_bar_demo.png" width="82%" alt="dwm bar">
</div>

> Powered by **[dwm](https://dwm.suckless.org)** by suckless.org, patched through **[dwm-flexipatch](https://github.com/bakkeby/dwm-flexipatch)** by Stein Bakkeby (bakkeby). ❤️

The main X11 session here, set up to feel like the **[bspwm](../bspwm)** one it replaces.

- **Same layout as bspwm** — nine tags `一 二 三 四 五 六 七 八 九`, 2px borders and gaps, the same window rules.
- **A bar that looks like polybar** — fed by **[dwmblocks](../dwmblocks)**.
- **Every key in one file** — `config.h`, no **[sxhkd](../sxhkd)** needed.
- **Small extras** — a scratchpad terminal, programs that take their terminal's place (swallow), and a restart that keeps windows on their tags.

### Keybindings

`super` is the Windows key.

#### Windows

| Keys | Action |
|------|--------|
| `super + {h,j,k,l}` | Focus left / down / up / right |
| `super + q` / `super + shift + q` | Close / force-kill |
| `super + d` | Toggle floating |
| `super + f` / `super + shift + f` | Monocle / fullscreen |
| `super + Return` | Make it the main window |
| `super + alt + {h,l}` | Shrink / grow the main area |
| `super + {arrows}` | Move a floating window |
| `super + drag` | Move (left button) / resize (right button) |
| `super + grave` | Show / hide the scratchpad terminal |

#### Tags and monitors

| Keys | Action |
|------|--------|
| `super + {1-9}` | Go to tag |
| `super + shift + {1-9}` | Send window to tag |
| `super + ctrl + {1-9}` | Also show tag |
| `ctrl + alt + {Left,Right}` | Previous / next tag |
| `ctrl + shift + {Left,Right}` | Move window to previous / next tag and follow |
| `alt + Tab` / `alt + grave` | Last window / last tag |
| `super + {comma,period}` | Focus previous / next monitor |
| `super + shift + {comma,period}` | Send window to previous / next monitor |

#### Apps

| Keys | Action |
|------|--------|
| `super + space` | Launcher (rofi) |
| `super + t` | Terminal |
| `super + w` | Firefox |
| `super + m` / `alt + n` | Mail (neomutt) / RSS (newsboat) |
| `super + y` / `super + o` | YouTube (ytfzf) / htop |
| `super + v` | Clipboard history |

#### System

| Keys | Action |
|------|--------|
| `super + p` | Power menu |
| `alt + l` | Lock screen |
| `Print` / `shift + Print` | Screenshot / screenshot a selection |
| Volume and brightness keys | Change them, with a popup |
| `super + shift + n` | Do not disturb |
| `shift + alt + t` | Running torrents |
| `super + b` | Hide / show the bar |
| `super + alt + r` / `super + alt + q` | Restart / quit dwm |

### The bar

- **Left** — launcher button, layout, tags (blue = current, purple = has windows), network speed and battery.
- **Middle** — the clock.
- **Right** — a do-not-disturb bell (a moon while it's on), uptime, CPU, CPU temperature (red from 85°C), memory, disk, volume, brightness and the power button. Click the bell to toggle do-not-disturb, and click or scroll on volume and brightness to change them.

The status text comes from **[dwmblocks](../dwmblocks)**, one small script per block.

### Changing things

1. Edit [`config.h`](config.h) for keys, colors and window rules, or [`patches.h`](patches.h) to switch a flexipatch patch on or off.
2. Run `dwm/build.sh`.
3. Press `super + alt + r`. dwm restarts in place and windows stay where they were.

### Files

| File | What it is |
|------|------------|
| [`patches.h`](patches.h) | Which flexipatch patches are on (anything not listed is off) |
| [`config.h`](config.h) | Keys, colors, rules and bar layout |
| [`build.sh`](build.sh) | Builds dwm from flexipatch at a pinned version |
| [`dwm-session`](dwm-session) | Starts the background programs, then dwm |
| [`dwm.desktop`](dwm.desktop) | Adds dwm to the login screen |

### Setup

Needs `git`, `base-devel`, `libxft`, `libxinerama` and `libxcb` to build, plus `xdotool` for the force-kill key. `setup.sh` builds it and installs the login entry; then pick **dwm** at the login screen.

### License

`config.h` and `patches.h` are adapted from **dwm-flexipatch**, which carries dwm's MIT license; its copyright notice is kept in [`LICENSE`](LICENSE).
