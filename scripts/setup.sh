#!/bin/sh
# Downloads the prebuilt Qt that this library is built and tested with by itself, on macOS and Linux.
# It goes into the folder named by the QT_ROOT environment variable, for a Qt folder that several
# projects share, or else into .qt/. Requires uv (https://docs.astral.sh/uv/). An app that fetches
# the library brings its own Qt.
#
# The Qt version is pinned here, in setup.ps1 and in CMakePresets.json: change all three together.

set -eu

QT_VERSION=6.10.3
case "$(uname -s)" in
Darwin) QT_HOST=mac QT_ARCH=clang_64 QT_ARCH_DIR=macos QT_ARCHIVES=qtbase ;;
Linux) QT_HOST=linux QT_ARCH=linux_gcc_64 QT_ARCH_DIR=gcc_64 QT_ARCHIVES='qtbase icu' ;;
*)
    echo "Not a system this script knows. On Windows run scripts/setup.ps1." >&2
    exit 1
    ;;
esac

ROOT=$(cd "$(dirname "$0")/.." && pwd)
QT_INSTALL_ROOT=${QT_ROOT:-$ROOT/.qt}
QT_DIR="$QT_INSTALL_ROOT/$QT_VERSION/$QT_ARCH_DIR"

if [ -d "$QT_DIR/lib/cmake/Qt6Widgets" ]; then
    echo "Qt $QT_VERSION already installed at $QT_DIR"
    exit 0
fi
if ! command -v uvx >/dev/null 2>&1; then
    echo "uv is required. Install it from https://docs.astral.sh/uv/ and run this script again." >&2
    exit 1
fi

# shellcheck disable=SC2086 # the archives are separate words
uvx --from aqtinstall aqt install-qt "$QT_HOST" desktop "$QT_VERSION" "$QT_ARCH" \
    -O "$QT_INSTALL_ROOT" --archives $QT_ARCHIVES

echo "Qt $QT_VERSION installed at $QT_DIR"
