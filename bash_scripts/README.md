# Personal Scripts

Personal utility scripts for this setup, organized by category below. `setup.sh` deploys this directory as **`~/bin/bash_scripts`**.

## Scripts

What each script does and what it's good for.

| Script | What it does | Features |
|--------|---------------|----------|
| `files/copy.sh` | Parallel `rsync` copy | worker pool, progress bar, dry-run, resumable |
| `files/smart-extract.sh` | Extracts an archive | single-root detection, collision-safe, multi-format |
| `files/lfmount` | Mounts/unlocks a block device | `fzf` picker, LUKS unlock, default mountpoint |
| `files/pdf-thumbnail.sh` | Renders a PDF thumbnail | first-page render, rofi preview |
| `media/random-wallpaper.sh` | Random wallpaper cycler | no-repeat picks, X11 only |
| `media/ytfzf` | Searches YouTube and plays or downloads a video | `fzf` picker, thumbnails, `mpv` playback |
| `media/ytmp3` | Downloads audio as an mp3 | `yt-dlp` based, link from clipboard, rofi name prompt |
| `launchers/aliasmanager.sh` | Picks an alias and runs it | `fzf` picker, runs in current shell |
| `launchers/rofi-bangs` | One rofi menu that opens the other launchers | apps, passwords, bookmarks, aliases, music, books, global search |
| `web/urlportal.sh` | Routes a URL to the right opener | type-based dispatch, DuckDuckGo redirect decoding |
| `torrents/transadd` | Adds a magnet link or `.torrent` to your own transmission-daemon | starts the daemon if it's not running, lock-protected against adding several at once, notify-send feedback |
| `torrents/tordone` | Runs when a torrent finishes downloading | dunst notification with an "Open folder" action into `yazi` |
| `torrents/notifytorrents` | Shows your current torrents in a notification | handles no-daemon and no-torrents cases, robust to variable-width columns |
| `torrents/torque` | Small terminal UI for transmission-daemon | live list, start/pause/remove, add a magnet, vim keys |
| `torrents/transclr` | Clears finished torrents from the list | keeps the downloaded files, handles torrents with errors |
| `system/brightness-osd.sh` | Changes screen brightness with an on-screen popup | progress-bar notification, never drops below 5% |
| `system/polybar-brightness-status.sh` | Brightness readout for polybar | icon ramp, updates almost instantly |

## Note

Most of these scripts are not originally mine. I've collected them from various sources over time and made some changes to fit my setup. I don't remember all the original authors, but I've credited a few in the main README.
