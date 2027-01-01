#!/bin/sh
# Starts the app from its disk image, and passes when it has saved its first dashboard.
#
#     sh examples/dashboard/packaging/check.sh <the disk image>

set -eu
work=$(mktemp -d)
pid=
finish() {
    [ -z "$pid" ] || kill "$pid" 2>/dev/null || true
    hdiutil detach -quiet "$work/image" || hdiutil detach -quiet -force "$work/image" || true
    rm -rf "$work/data"
    rmdir "$work/image" "$work" || true
}
trap finish EXIT

mkdir "$work/image" "$work/data"
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$work/image" "$1"
"$work/image/Mirante Dashboard Example.app/Contents/MacOS/Mirante Dashboard Example" "$work/data" &
pid=$!

for _ in $(seq 60); do
    if [ -n "$(find "$work/data" -name '*.json')" ] && kill -0 "$pid" 2>/dev/null; then
        echo "The app starts."
        exit 0
    fi
    kill -0 "$pid" 2>/dev/null || break
    sleep 1
done
echo "The app did not start." >&2
exit 1
