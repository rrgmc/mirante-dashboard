#!/bin/sh
# Signs the app in a disk image of cpack, puts it into a new image, and has Apple notarize that.
#
#     sh examples/dashboard/packaging/sign.sh <disk image> <new disk image> <identity>
#
# The identity "-" signs ad hoc and notarizes nothing, to try the script. "Developer ID Application"
# needs an App Store Connect API key: NOTARY_KEY (the path of the .p8 file), NOTARY_KEY_ID and
# NOTARY_ISSUER.

set -eu
SOURCE=$1
IMAGE=$2
IDENTITY=$3
NAME="Mirante Dashboard Example"

WORK=$(mktemp -d)
finish() {
    [ ! -d "$WORK/mounted/$NAME.app" ] || hdiutil detach -quiet -force "$WORK/mounted" || return
    rm -rf "${WORK:?}"
}
trap finish EXIT

mkdir "$WORK/mounted" "$WORK/new"
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$WORK/mounted" "$SOURCE"
APP="$WORK/new/$NAME.app"
ditto "$WORK/mounted/$NAME.app" "$APP"
hdiutil detach -quiet "$WORK/mounted" || hdiutil detach -quiet -force "$WORK/mounted"
ln -s /Applications "$WORK/new/Applications"

# Notarizing needs the hardened runtime and the time stamp.
OPTIONS=
[ "$IDENTITY" = "-" ] || OPTIONS="--options runtime --timestamp"
sign() {
    # shellcheck disable=SC2086 # several options
    codesign --force $OPTIONS --sign "$IDENTITY" "$1"
}
# From the inside out, as the signature of a bundle covers what is in it.
find "$APP/Contents/PlugIns" -type f -name '*.dylib' > "$WORK/parts"
find "$APP/Contents/Frameworks" -maxdepth 1 -name '*.framework' >> "$WORK/parts"
while read -r part; do sign "$part"; done < "$WORK/parts"
sign "$APP"
codesign --verify --strict --deep "$APP"

rm -f "$IMAGE"
hdiutil create -quiet -volname "$NAME" -srcfolder "$WORK/new" -fs HFS+ -format UDZO "$IMAGE"
[ "$IDENTITY" != "-" ] || exit 0
codesign --sign "$IDENTITY" --timestamp "$IMAGE"

notary() {
    xcrun notarytool "$@" --key "$NOTARY_KEY" --key-id "$NOTARY_KEY_ID" --issuer "$NOTARY_ISSUER"
}
# notarytool can exit with 0 for a file that Apple refused.
RESULT=$(notary submit "$IMAGE" --wait)
echo "$RESULT"
if ! echo "$RESULT" | grep -q "status: Accepted"; then
    echo "Apple refused it:" >&2
    notary log "$(echo "$RESULT" | awk '/^ *id:/ { print $2; exit }')" >&2 || true
    exit 1
fi
attempt=1
until xcrun stapler staple "$IMAGE"; do # Apple's server has the ticket a moment later
    [ "$attempt" -lt 5 ] || exit 1
    attempt=$((attempt + 1))
    sleep 20
done
spctl --assess --type open --context context:primary-signature --verbose "$IMAGE"
