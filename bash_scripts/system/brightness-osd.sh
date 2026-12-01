#!/bin/bash
# Brightness OSD: adjusts screen brightness via xbacklight and shows a dunst
# progress-bar notification for it, replacing itself instead of stacking.

STEP=5
# 0% turns this panel's backlight fully off (black screen), so stop above it.
MIN=5

case "$1" in
    up)   xbacklight -inc "$STEP" ;;
    down)
        current=$(xbacklight -get | cut -d. -f1)
        if (( current - STEP < MIN )); then
            xbacklight -set "$MIN"
        else
            xbacklight -dec "$STEP"
        fi
        ;;
    *) echo "usage: $0 {up|down}" >&2; exit 1 ;;
esac

# Refresh dwm's brightness block now rather than at its next poll.
pkill --signal RTMIN+2 -x dwmblocks

bright=$(xbacklight -get | cut -d. -f1)

dunstify -a "brightness" -u low -i display-brightness \
    --stack-tag brightness -h int:value:"$bright" "Brightness: ${bright}%"
