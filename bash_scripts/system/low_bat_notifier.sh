#!/bin/bash
# Warns with a critical notification when the battery runs low while
# discharging: up to WARNINGS times, POLL_INTERVAL apart, then quiet until the
# charger is plugged back in. Started from bspwmrc.

POLL_INTERVAL=120    # seconds between battery checks
LOW_BAT=33           # below this percentage counts as low
WARNINGS=3           # warnings per discharge before going quiet

# If BAT0 doesn't work for you, check available devices with:
#   ls -1 /sys/class/power_supply/
BAT_PATH=${BAT_PATH:-/sys/class/power_supply/BAT0}

[[ -r $BAT_PATH/capacity && -r $BAT_PATH/status ]] || exit 0

# One copy at a time: bspwmrc runs this again on every reload, and a second
# copy should just leave. Children get 9>&- so a sleep left behind by a killed
# copy can't keep holding the lock.
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/low_bat_notifier.lock"
flock -n 9 || exit 0

warned=0
while true; do
    percent=$(<"$BAT_PATH/capacity")
    status=$(<"$BAT_PATH/status")

    if [[ $status != Discharging ]]; then
        warned=0
    elif (( percent < LOW_BAT && warned < WARNINGS )); then
        notify-send --urgency=critical "$percent% : Low Battery!" 9>&-
        warned=$((warned + 1))
    fi

    sleep "$POLL_INTERVAL" 9>&-
done
