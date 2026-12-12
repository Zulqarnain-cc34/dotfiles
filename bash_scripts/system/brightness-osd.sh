#!/bin/bash
# Brightness OSD: adjusts screen brightness via brightnessctl and shows a dunst
# progress-bar notification for it, replacing itself instead of stacking.
# brightnessctl writes /sys/class/backlight/*/brightness directly, which only
# works with the user in the video group -- the repo's 90-backlight.rules
# handles that chgrp on boot.

STEP=5
# 0% turns this panel's backlight fully off (black screen), so stop above it.
MIN=5

pct() { brightnessctl -m | awk -F, '{gsub("%","",$4); print $4}'; }

case "$1" in
    up)   brightnessctl -q set "+${STEP}%" ;;
    down)
        current=$(pct)
        if (( current - STEP < MIN )); then
            brightnessctl -q set "${MIN}%"
        else
            brightnessctl -q set "${STEP}%-"
        fi
        ;;
    *) echo "usage: $0 {up|down}" >&2; exit 1 ;;
esac

# Refresh dwm's brightness block now rather than at its next poll.
pkill --signal RTMIN+2 -x dwmblocks

bright=$(pct)

dunstify -a "brightness" -u low -i display-brightness \
    --stack-tag brightness -h int:value:"$bright" "Brightness: ${bright}%"
