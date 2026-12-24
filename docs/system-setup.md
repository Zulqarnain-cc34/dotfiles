# System-level setup

Things that live outside `$HOME` but are needed for this setup to work well on an old Haswell-era laptop. Dotfiles alone don't cover them — these are system state (`/etc/`, kernel cmdline, services).

Run once per machine, after [`INSTALL.md`](INSTALL.md).

## 1. Audio: pipewire-pulse

The `sb-volume` dwm bar module and anything else using `pactl` needs a PulseAudio API server. On a fresh machine where pipewire is installed but `pipewire-pulse` isn't, the module silently prints nothing and apps can't adjust volume.

```sh
sudo pacman -S pipewire-pulse pipewire-alsa wireplumber
systemctl --user enable --now pipewire-pulse.socket
```

## 2. Memory watchdog: systemd-oomd

Catches runaway memory use and kills the heaviest process before the kernel OOM-killer deadlocks the whole session. Already shipped with systemd, just off by default.

```sh
sudo systemctl enable --now systemd-oomd.service
```

## 3. Swap: zram instead of a disk partition

Compressed in-RAM swap. Much faster than a swap partition on the same SSD as root, and avoids the I/O thrash that can lock a desktop under memory pressure.

```sh
sudo pacman -S zram-generator
sudo tee /etc/systemd/zram-generator.conf >/dev/null <<'EOF'
[zram0]
zram-size = min(ram / 2, 4096)
compression-algorithm = zstd
swap-priority = 100
EOF
sudo systemctl daemon-reload
sudo systemctl start systemd-zram-setup@zram0.service
```

A pre-existing disk swap partition (if any) is fine to leave in place at low priority as a cold fallback.

## 4. Intel Haswell GPU freeze workaround

Haswell-era Intel iGPUs hang on recent mainline kernels when Panel Self-Refresh kicks in. Symptom: hard freeze requiring the power button. Fix: disable PSR on the kernel cmdline.

Edit `/etc/default/grub`, append `i915.enable_psr=0` to `GRUB_CMDLINE_LINUX_DEFAULT`, then:

```sh
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

Reboot. Confirm with `cat /proc/cmdline` — it should include `i915.enable_psr=0`.

Only needed on Haswell (and a few other old Intel generations). Skip on anything newer.

## 5. LTS kernel as a fallback

Insurance against a bad `linux` update. GRUB picks it up automatically after installation.

```sh
sudo pacman -S linux-lts linux-lts-headers
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

Default boot stays on `linux`; LTS shows up under GRUB's "Advanced options" submenu.

## 6. Udev rules

Two custom rules under `/etc/udev/rules.d/`.

### `40-monitor-hotplug.rules` — route hotplug to the user session

Overrides the `autorandr` package's own rule, which starts a *system* `autorandr.service` with no `DISPLAY`/`XAUTHORITY` — it can never reach the X server. This version targets the user-session unit instead, so plugging in or removing an external monitor actually triggers autorandr.

```sh
sudo tee /etc/udev/rules.d/40-monitor-hotplug.rules >/dev/null <<'EOF'
ACTION=="change", SUBSYSTEM=="drm", RUN+="/bin/sh -c 'user=$$(/usr/bin/loginctl show-session $$(/usr/bin/loginctl show-seat seat0 -p ActiveSession --value) -p Name --value) && exec /usr/bin/systemctl --user --machine=$$user@.host start autorandr.service'"
EOF
```

### `90-backlight.rules` — let the `video` group adjust brightness

So the brightness keys work without sudo.

```sh
sudo tee /etc/udev/rules.d/90-backlight.rules >/dev/null <<'EOF'
SUBSYSTEM=="backlight", ACTION=="add", RUN+="/usr/bin/chgrp video $sys$devpath/brightness", RUN+="/usr/bin/chmod g+w $sys$devpath/brightness"
EOF
```

Reload udev after either change:

```sh
sudo udevadm control --reload-rules
```

## 7. Enable the services this setup expects

Not system *tweaks* exactly, but state a reinstall would lose.

```sh
# System-level
sudo systemctl enable --now NetworkManager sddm bluetooth docker tailscaled

# User-level (run as the login user, no sudo)
systemctl --user enable --now mpd gcr-ssh-agent.socket
```

Trim the list to what you actually use — `tailscaled` and `docker` are only useful if you've installed them, and `mpd` only if you keep a music library.

## 8. User group memberships

Grants permission for common laptop things without sudo. Run once, then log out and back in.

```sh
sudo usermod -aG video,audio,docker "$USER"
```

- `video` — adjust backlight (paired with the udev rule above)
- `audio` — direct ALSA/PulseAudio access for some apps
- `docker` — run `docker` commands without sudo (skip if you'd rather keep docker sudo-gated)

## 9. Xorg keyboard configs

Two files under `/etc/X11/xorg.conf.d/` — a US layout with CapsLock remapped to Escape, and a persistent keyboard repeat rate that survives udev re-adds (the one `xset r rate` alone doesn't).

```sh
sudo tee /etc/X11/xorg.conf.d/00-keyboard.conf >/dev/null <<'EOF'
Section "InputClass"
    Identifier "system-keyboard"
    MatchIsKeyboard "on"
    Option "XkbLayout" "us"
    Option "XkbModel" "pc105"
    Option "XkbOptions" "caps:escape"
EndSection
EOF

sudo tee /etc/X11/xorg.conf.d/10-keyboard-repeat.conf >/dev/null <<'EOF'
# X resets a keyboard to its built-in 660/25 repeat rate every time the device
# is re-added, and a udev "change" trigger (systemd's pacman hook runs one after
# any package touches udev rules) re-adds every keyboard. Setting the rate here
# makes X apply it on each re-add, instead of an `xset` that only covers the
# devices present at login.
#
# The second value is repeats per second since xorg-server 26.1, same as
# `xset r rate 300 50`. Up to 21.1 it was the gap in ms, so 50/s was "300 20".
Section "InputClass"
    Identifier "keyboard-repeat-rate"
    MatchIsKeyboard "on"
    Option "AutoRepeat" "300 50"
EndSection
EOF
```

Takes effect on next X server start (log out / log back in).

## 10. Weekly SSD TRIM

Keeps SSD write performance from degrading over time. Ships with `util-linux`, just needs enabling.

```sh
sudo systemctl enable --now fstrim.timer
```

Runs `fstrim` on every mounted SSD once a week. Skip on an HDD-only machine.

## 11. Pacman mirrorlist

A fresh install ships with a worldwide-random mirrorlist, which is slow from most places. Pick geographically-close mirrors once with `reflector`:

```sh
sudo pacman -S reflector
sudo reflector --country Pakistan,India --latest 15 --protocol https --sort rate --save /etc/pacman.d/mirrorlist
```

Swap the `--country` list for wherever you are. This is a one-shot — the mirrorlist stays pinned until the next time you run it. (A weekly `reflector.timer` exists if you want it automated, but pinning by hand works fine for a personal machine.)

## 12. GRUB theme

The current setup uses a custom GRUB theme that no package provides, so a reinstall boots into stock GRUB. The theme assets live in the `local/` sibling directory next to this repo (same split as the SDDM themes — see [`sddm/sddm.conf`](../sddm/sddm.conf)):

```
../local/grub/themes/Stylish-1080p/
```

Copy it into place, point GRUB at it, regenerate:

```sh
sudo cp -r ../local/grub/themes/Stylish-1080p /usr/share/grub/themes/Stylish
sudo sed -i 's|^#*GRUB_THEME=.*|GRUB_THEME="/usr/share/grub/themes/Stylish/theme.txt"|' /etc/default/grub
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

If `/etc/default/grub` doesn't already have a `GRUB_THEME=` line, append the `GRUB_THEME="..."` line to it by hand, then run `grub-mkconfig`. Skip entirely for a plain-GRUB look.

## 13. CPU frequency governor

A fresh Arch install leaves every core on the `performance` governor, which pins the CPU near its top P-state regardless of load — fine on a desktop, wasteful on a laptop. `schedutil` is the kernel-side governor that most mainstream distros default to now: it ramps with the scheduler's utilization signal, so it still spikes to full speed under load but drops back to a low P-state when idle.

Install `cpupower`, set `GOVERNOR` in its config file, enable the service:

```sh
sudo pacman -S cpupower
sudo sed -i "s|^#*GOVERNOR=.*|GOVERNOR='schedutil'|" /etc/default/cpupower-service.conf
sudo systemctl enable --now cpupower.service
```

Confirm:

```sh
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor   # should print schedutil per core
```

The Arch package's config file (`/etc/default/cpupower-service.conf`) ships with every line commented out and lists only the pre-schedutil governors by name — passing `schedutil` still works, since `cpupower` just hands the name to the kernel, and the kernel accepts anything in `scaling_available_governors`.

On a desktop or when peak throughput matters more than battery, leave the default `performance`. Other options the kernel exposes: `ondemand`, `conservative`, `powersave`, `userspace`.

## 14. Pacman cache auto-trim

`/var/cache/pacman/pkg/` keeps every version of every package pacman ever downloaded, and grows unbounded without intervention — a year of upgrades is easily several GiB. `setup.sh` symlinks a `clean-cache.hook` into `/etc/pacman.d/hooks/` that runs `paccache -rk3` after every pacman transaction, keeping the three most recent versions of each package and deleting the rest.

The hook needs `paccache` from `pacman-contrib`:

```sh
sudo pacman -S pacman-contrib
```

To reclaim the backlog (uninstalled packages still sitting in cache) one time, separate from the hook:

```sh
sudo paccache -ruk0   # removes cached versions of packages no longer installed
```

That flag combination keeps cache for currently-installed packages intact and only deletes cache entries for packages pacman no longer has record of.
