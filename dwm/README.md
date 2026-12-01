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

The replacement for **[bspwm](../bspwm)**, set up to feel the same: nine tags labelled `一 二 三 四 五 六 七 八 九`, 2px borders and gaps, the same window rules and the same keys where dwm has an equivalent. The bar is dwm's own, built to look like the **polybar** one: the blue launcher button, the yellow layout box, tags colored by state, network speed and battery on the left, the clock in the middle, and uptime, CPU, memory, disk, volume, brightness and the red power button on the right. The status text comes from **[dwmblocks](../dwmblocks)**.

Only two files here are config: [`patches.h`](patches.h) switches flexipatch's patches on (anything not listed is off), and [`config.h`](config.h) is flexipatch's template with every switched-off patch stripped out. [`build.sh`](build.sh) fetches flexipatch at a pinned commit, copies both in and builds `dwm/dwm`; `setup.sh` runs it, and it rebuilds whenever either file changes. Two small bar modules flexipatch doesn't have, polybar-style tags and the centred clock, are written into `config.h` itself. [`dwm-session`](dwm-session) starts the same daemons as `bspwmrc` plus dwmblocks and then runs dwm, and [`dwm.desktop`](dwm.desktop) puts it on the SDDM login screen.

### Keybindings

Every key is in `config.h`, the usual dwm way, so dwm needs no **[sxhkd](../sxhkd)** (bspwm still uses it). Changing a key means rebuilding with `dwm/build.sh` and restarting dwm with `super + alt + r`.

| Keys | Action |
|------|--------|
| `super + alt + q` / `super + alt + r` | Quit / restart dwm in place (windows keep their tags) |
| `super + q` / `super + shift + q` | Close / force-kill focused window |
| `super + d` | Toggle floating/tiled |
| `super + f` | Toggle monocle |
| `super + shift + f` | Toggle real fullscreen |
| `super + b` | Toggle the bar |
| `super + Return` | Swap focused window with the master |
| `super + grave` | Show/hide the scratchpad terminal |
| `super + {1-9}` / `super + shift + {1-9}` | View / send to tag 1–9 |
| `super + ctrl + {1-9}` | Also show tag 1–9 |
| `super + {h,j,k,l}` | Focus west/south/north/east |
| `super + alt + {h,l}` | Shrink / grow the master area |
| `super + {Left,Down,Up,Right}` | Move floating window |
| `ctrl + alt + {Left,Right}` | Previous / next tag |
| `ctrl + shift + {Left,Right}` | Move window to previous/next tag and follow |
| `alt + Tab` / `alt + grave` | Last window / last tag |
| `super + {comma,period}` | Focus previous / next monitor |
| `super + shift + {comma,period}` | Send window to previous / next monitor |
| `super + drag` | Move (left button) / resize (right button) a window |

| `super + space` | rofi-bangs launcher |
| `super + t` / `super + y` / `super + o` / `super + w` | Terminal / ytfzf / htop / firefox |
| `super + m` / `alt + n` | neomutt / newsboat |
| `super + v` | clipmenu (rofi) |
| `super + p` | Power menu |
| `alt + l` | Lock screen (slock) |
| `super + shift + n` | Toggle do-not-disturb |
| `shift + alt + t` | Notify running torrents |
| `Print` / `shift + Print` | Screenshot full / selection (maim) |
| Volume and brightness keys | Change them, with an on-screen popup |

bspwm's preselection keys have no dwm equivalent, so they're gone here.

### License

`config.h` and `patches.h` are adapted from **dwm-flexipatch**, which carries dwm's MIT license; its copyright notice is kept in [`LICENSE`](LICENSE).

### Setup

Requires `git`, `base-devel`, `libxft`, `libxinerama` and `libxcb` to build, and `xdotool` for the force-kill key. `setup.sh` builds it and links `dwm-session` and `dwm.desktop` into place (with sudo).
