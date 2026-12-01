#!/bin/bash
# Volume OSD: adjusts the default sink and shows a dunst progress-bar
# notification for it, replacing itself instead of stacking.

STEP=5
# Past 100% pulseaudio boosts the signal in software, which clips and distorts.
MAX=100
SINK=@DEFAULT_SINK@

case "$1" in
    up)
        pactl set-sink-mute "$SINK" false
        current=$(pactl get-sink-volume "$SINK" | awk '/Volume:/ { print $5 }' | tr -d '%')
        if (( current + STEP > MAX )); then
            pactl set-sink-volume "$SINK" "${MAX}%"
        else
            pactl set-sink-volume "$SINK" "+${STEP}%"
        fi
        ;;
    down) pactl set-sink-mute "$SINK" false; pactl set-sink-volume "$SINK" "-${STEP}%" ;;
    mute) pactl set-sink-mute "$SINK" toggle ;;
    *) echo "usage: $0 {up|down|mute}" >&2; exit 1 ;;
esac

# Refresh dwm's volume block now rather than at its next poll.
pkill --signal RTMIN+1 -x dwmblocks

vol=$(pactl get-sink-volume "$SINK" | awk '/Volume:/ { print $5 }' | tr -d '%')
muted=$(pactl get-sink-mute "$SINK" | awk '{ print $2 }')

if [[ "$muted" == "yes" ]]; then
    dunstify -a "volume" -u low -i audio-volume-muted \
        --stack-tag volume "Volume muted"
else
    icon=audio-volume-high
    (( vol < 30 )) && icon=audio-volume-low
    (( vol == 0 )) && icon=audio-volume-muted
    dunstify -a "volume" -u low -i "$icon" \
        --stack-tag volume -h int:value:"$vol" "Volume: ${vol}%"
fi
