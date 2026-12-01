#!/usr/bin/env bash
# Build dwmblocks-async, the status bar feeder for dwm, at a pinned commit with
# this folder's config.h copied in.
#
# The repo keeps no binaries (see scripts/validate.sh), so setup.sh runs this to
# put the binary at dwmblocks/dwmblocks. It rebuilds when config.h or this script
# (the pinned commit) changed since the last build; pass -f to force one.
set -euo pipefail

DWMBLOCKS_REPO=https://github.com/UtkarshVerma/dwmblocks-async
DWMBLOCKS_COMMIT=469e6841432693d81a17088706d99ef044a29936

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin="$here/dwmblocks"
src="${XDG_CACHE_HOME:-$HOME/.cache}/dwmblocks-async"

force=0
[[ "${1:-}" == "-f" ]] && force=1

if [[ "$force" -eq 0 && -x "$bin" && "$bin" -nt "$here/config.h" && "$bin" -nt "${BASH_SOURCE[0]}" ]]; then
    echo "dwmblocks: already built ($bin)"
    exit 0
fi

for tool in git make cc pkg-config; do
    if ! command -v "$tool" >/dev/null; then
        echo "dwmblocks: $tool is needed to build it (install git and base-devel)." >&2
        exit 1
    fi
done

[[ -d "$src/.git" ]] || git clone --quiet "$DWMBLOCKS_REPO" "$src"
if ! git -C "$src" cat-file -e "$DWMBLOCKS_COMMIT^{commit}" 2>/dev/null; then
    git -C "$src" fetch --quiet origin
fi
git -C "$src" checkout --quiet --force "$DWMBLOCKS_COMMIT"
git -C "$src" clean --quiet -fdx

cp "$here/config.h" "$src/"

echo "dwmblocks: building from source..."
make -C "$src" >/dev/null
# Renamed into place, so a running copy doesn't stop the rebuild ("Text file busy").
cp "$src/build/dwmblocks" "$bin.new"
mv -f "$bin.new" "$bin"
echo "dwmblocks: built -> $bin"
