#!/usr/bin/env bash
# Build dwm from dwm-flexipatch at a pinned commit, with this folder's config.h
# and patches.h copied in.
#
# The repo keeps no binaries (see scripts/validate.sh), so setup.sh runs this to
# put the binary at dwm/dwm. It rebuilds when config.h, patches.h or this script
# (the pinned commit) changed since the last build; pass -f to force one.
set -euo pipefail

FLEXIPATCH_REPO=https://github.com/bakkeby/dwm-flexipatch
FLEXIPATCH_COMMIT=2b8821250921c798a0287a5a238f497dbf455a42

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin="$here/dwm"
src="${XDG_CACHE_HOME:-$HOME/.cache}/dwm-flexipatch"

force=0
[[ "${1:-}" == "-f" ]] && force=1

if [[ "$force" -eq 0 && -x "$bin" && "$bin" -nt "$here/config.h" && "$bin" -nt "$here/patches.h" \
      && "$bin" -nt "${BASH_SOURCE[0]}" ]]; then
    echo "dwm: already built ($bin)"
    exit 0
fi

for tool in git make cc; do
    if ! command -v "$tool" >/dev/null; then
        echo "dwm: $tool is needed to build it (install git and base-devel)." >&2
        exit 1
    fi
done

[[ -d "$src/.git" ]] || git clone --quiet "$FLEXIPATCH_REPO" "$src"
if ! git -C "$src" cat-file -e "$FLEXIPATCH_COMMIT^{commit}" 2>/dev/null; then
    git -C "$src" fetch --quiet origin
fi
git -C "$src" checkout --quiet --force "$FLEXIPATCH_COMMIT"
git -C "$src" clean --quiet -fdx

cp "$here/config.h" "$here/patches.h" "$src/"

echo "dwm: building from source..."
# The swallow patch needs the xcb libraries, which config.mk leaves commented out.
make -C "$src" XCBLIBS="-lX11-xcb -lxcb -lxcb-res" >/dev/null
# A running dwm session executes dwm/dwm, and writing over a running binary
# fails with "Text file busy". A rename swaps it in safely, and the session
# picks the new one up on its next restart.
cp "$src/dwm" "$bin.new"
mv -f "$bin.new" "$bin"
echo "dwm: built -> $bin"
