#!/usr/bin/env python3
"""Makes the icons of the example app from docs/icon.svg, on a Mac.

    python3 scripts/make-icons.py

Run it after a change of the drawing, and commit what it writes: example.ico for Windows and
example.icns for macOS, in examples/dashboard/packaging. Needs rsvg-convert (brew install librsvg).
"""

import os
import struct
import subprocess
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DRAWING = os.path.join(ROOT, "docs", "icon.svg")
OUT = os.path.join(ROOT, "examples", "dashboard", "packaging")

WINDOWS_SIZES = (16, 20, 24, 32, 40, 48, 64, 256)
# The drawing's tile is 240 of 256 wide. On macOS a tile is 824 of 1024, and the rest is margin.
MAC_SCALE = (824 / 1024) / (240 / 256)


def draw(path, size, scale=1.0):
    """Draws the icon into a square PNG of `size` pixels, centered."""
    inner = size * scale
    margin = (size - inner) / 2
    subprocess.run(
        ["rsvg-convert", f"--width={inner}", f"--height={inner}", f"--left={margin}",
         f"--top={margin}", f"--page-width={size}", f"--page-height={size}",
         f"--output={path}", DRAWING],
        check=True)


def make_ico(folder):
    """An .ico file is a table of sizes, followed by the pictures, here as PNG."""
    pictures = []
    for size in WINDOWS_SIZES:
        path = os.path.join(folder, f"{size}.png")
        draw(path, size)
        with open(path, "rb") as file:
            pictures.append(file.read())
    offset = 6 + 16 * len(pictures)
    table = struct.pack("<HHH", 0, 1, len(pictures))
    for size, picture in zip(WINDOWS_SIZES, pictures):
        side = size % 256  # 0 stands for 256
        table += struct.pack("<BBBBHHII", side, side, 0, 0, 1, 32, len(picture), offset)
        offset += len(picture)
    with open(os.path.join(OUT, "example.ico"), "wb") as file:
        file.write(table + b"".join(pictures))


def make_icns(folder):
    iconset = os.path.join(folder, "example.iconset")
    os.mkdir(iconset)
    for size in (16, 32, 128, 256, 512):
        draw(os.path.join(iconset, f"icon_{size}x{size}.png"), size, MAC_SCALE)
        draw(os.path.join(iconset, f"icon_{size}x{size}@2x.png"), size * 2, MAC_SCALE)
    subprocess.run(
        ["iconutil", "--convert", "icns", "--output", os.path.join(OUT, "example.icns"), iconset],
        check=True)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as temporary:
        make_ico(temporary)
        make_icns(temporary)
