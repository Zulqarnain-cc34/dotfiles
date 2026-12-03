// Adapted from config.h in dwmblocks-async by Utkarsh Verma
// (https://github.com/UtkarshVerma/dwmblocks-async). GPL-2.0: see LICENSE in
// this folder.

#ifndef CONFIG_H
#define CONFIG_H

// Each block prints its own leading gap (polybar's module margins), so the
// right-hand status ends flush at the power button and an empty block leaves
// no gap behind.
#define DELIMITER ""

// Status2d colour codes count towards this, so it's roomier than the default.
#define MAX_BLOCK_OUTPUT_LENGTH 60

#define CLICKABLE_BLOCKS 1
#define LEADING_DELIMITER 0
#define TRAILING_DELIMITER 0

// X(icon, cmd, interval, signal). The scripts are in blocks/, which
// dwm-session puts on PATH. Blocks before sb-split go on the right of the bar
// and the ones after it on the left, like polybar's modules-right and -left.
// Signals: volume-osd.sh, brightness-osd.sh and dunst-dnd-toggle.sh send 1, 2
// and 14 after a change.
// Every other block gets one too, only so it has a marker of its own: dwm
// hands a block without one the clicks of its clickable neighbour, so a click
// on the CPU would mute the volume. 10 is skipped, it would be a newline.
#define BLOCKS(X)                     \
    X("", "sb-dnd", 5, 14)            \
    X("", "sb-uptime", 60, 5)         \
    X("", "sb-cpu", 2, 6)             \
    X("", "sb-temp", 2, 13)           \
    X("", "sb-memory", 2, 7)          \
    X("", "sb-disk", 30, 8)           \
    X("", "sb-volume", 5, 1)          \
    X("", "sb-brightness", 5, 2)      \
    X("", "sb-power", 0, 3)           \
    X("", "sb-split", 0, 0)           \
    X("", "sb-netspeed up", 1, 9)     \
    X("", "sb-netspeed down", 1, 11)  \
    X("", "sb-battery", 5, 12)        \
    X("", "sb-mpd", 1, 4)

#endif  // CONFIG_H
