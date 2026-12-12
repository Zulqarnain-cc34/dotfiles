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
