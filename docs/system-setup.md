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
