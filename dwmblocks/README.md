<div align="center">
  <h1>dwmblocks</h1>
  <p><em>The status text in <strong>dwm</strong>'s bar, one small script per block.</em></p>
  <a href="https://github.com/UtkarshVerma/dwmblocks-async"><img src="https://img.shields.io/badge/upstream-UtkarshVerma%2Fdwmblocks--async-1a1b26?style=flat-square&logo=github&logoColor=white" alt="upstream"></a>
  <a href="https://github.com/UtkarshVerma/dwmblocks-async/stargazers"><img src="https://img.shields.io/github/stars/UtkarshVerma/dwmblocks-async?style=flat-square&color=ffce63&labelColor=1a1b26" alt="stars"></a>
  <img src="https://img.shields.io/badge/license-GPL--2.0-7aa2f7?style=flat-square&labelColor=1a1b26" alt="license">
</div>

> Powered by **[dwmblocks-async](https://github.com/UtkarshVerma/dwmblocks-async)** by Utkarsh Verma. ❤️

Each block in [`blocks/`](blocks) is a port of one **polybar** module, with the same icon, colour and wording, so the **[dwm](../dwm)** bar reads the same as the polybar one. [`config.h`](config.h) lists them in order: the blocks before `sb-split` go on the right of the bar, the ones after it on the left.

| Block | Shows | Clicks |
|-------|-------|--------|
| `sb-uptime` | Time since boot | |
| `sb-cpu` | CPU use | |
| `sb-memory` | Memory in use | |
| `sb-disk` | Space used on `/` | |
| `sb-volume` | Volume, or Muted | Left: mute · Right: volume menu · Scroll: change |
| `sb-brightness` | Screen brightness | Scroll: change |
| `sb-power` | The red power button | Left: power menu |
| `sb-netspeed up/down` | Wi-Fi upload / download speed | |
| `sb-battery` | Battery level, or Full | |

The volume and brightness keys refresh their blocks straight away. [`build.sh`](build.sh) builds dwmblocks-async at a pinned commit with `config.h` copied in; `setup.sh` runs it, and `dwm/dwm-session` starts it with `blocks/` on its `PATH`.

### License

`config.h` is adapted from **dwmblocks-async**'s own, which is GPL-2.0; its license is kept in [`LICENSE`](LICENSE). The block scripts are written for this repo.
