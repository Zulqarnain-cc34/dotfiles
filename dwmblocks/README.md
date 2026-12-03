<div align="center">
  <h1>dwmblocks</h1>
  <p><em>The status text in <strong>dwm</strong>'s bar, one small script per block.</em></p>
  <a href="https://github.com/UtkarshVerma/dwmblocks-async"><img src="https://img.shields.io/badge/upstream-UtkarshVerma%2Fdwmblocks--async-1a1b26?style=flat-square&logo=github&logoColor=white" alt="upstream"></a>
  <a href="https://github.com/UtkarshVerma/dwmblocks-async/stargazers"><img src="https://img.shields.io/github/stars/UtkarshVerma/dwmblocks-async?style=flat-square&color=ffce63&labelColor=1a1b26" alt="stars"></a>
  <img src="https://img.shields.io/badge/license-GPL--2.0-7aa2f7?style=flat-square&labelColor=1a1b26" alt="license">
  <br><br>
  <img src="../assets/dwm_bar_demo.png" width="82%" alt="dwm bar">
</div>

> Powered by **[dwmblocks-async](https://github.com/UtkarshVerma/dwmblocks-async)** by Utkarsh Verma. ❤️

Fills in the status part of the **[dwm](../dwm)** bar. Each block is a port of one **polybar** module, with the same icon, color and wording.

### The blocks

**Left of the clock**

| Block | Shows | Updates |
|-------|-------|---------|
| `sb-netspeed up` / `down` | Wi-Fi upload / download speed | Every second |
| `sb-battery` | Battery level, or Full | Every 5 s |
| `sb-mpd` | Song playing in mpd, hidden when stopped | Every second |

**Right of the clock**

| Block | Shows | Updates |
|-------|-------|---------|
| `sb-uptime` | Time since boot | Every minute |
| `sb-cpu` | CPU use | Every 2 s |
| `sb-temp` | CPU temperature, red from 85°C | Every 2 s |
| `sb-memory` | Memory in use | Every 2 s |
| `sb-disk` | Space used on `/` | Every 30 s |
| `sb-dnd` | Do not disturb: a blue bell, or a red crossed-out one while notifications are paused | Every 5 s, and straight away on the do-not-disturb key |
| `sb-volume` | Volume, or Muted | Every 5 s, and straight away on the volume keys |
| `sb-brightness` | Screen brightness | Every 5 s, and straight away on the brightness keys |
| `sb-power` | The red power button | — |

### Clicking

| Block | Left click | Right click | Scroll |
|-------|------------|-------------|--------|
| Do not disturb | Toggle it | — | — |
| Volume | Mute | Volume menu | Change volume |
| Brightness | — | — | Change brightness |
| Power | Power menu | — | — |
| mpd | Play / pause | — | Previous / next song |

### Adding or changing a block

1. Write a script in [`blocks/`](blocks) that prints one line. Start it with two spaces (the gap before the block), and color the icon with `^c#RRGGBB^…^d^`, keeping a space before `^d^` so wide icons aren't clipped.
2. Add it to [`config.h`](config.h): `X("", "script-name", seconds, signal)`. Blocks above `sb-split` go on the right of the bar, blocks below it on the left. Give it a signal number to make it clickable; the script then gets the button in `$BLOCK_BUTTON`.
3. Run `dwmblocks/build.sh`, then log out and back in.

### Files

| File | What it is |
|------|------------|
| [`config.h`](config.h) | Which blocks run, in what order, and how often |
| [`blocks/`](blocks) | One script per block |
| [`build.sh`](build.sh) | Builds dwmblocks-async at a pinned version |

`setup.sh` runs `build.sh`, and `dwm/dwm-session` starts dwmblocks with `blocks/` on its `PATH`.

### License

`config.h` is adapted from **dwmblocks-async**'s own, which is GPL-2.0; its license is kept in [`LICENSE`](LICENSE). The block scripts are written for this repo.
