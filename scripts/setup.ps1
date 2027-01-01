# Downloads the prebuilt Qt that this library is built and tested with by itself, on Windows. It goes
# into the folder named by the QT_ROOT environment variable, for a Qt folder that several projects
# share, or else into .qt/. Requires uv (https://docs.astral.sh/uv/). An app that fetches the library
# brings its own Qt.
#
# The Qt version is pinned here, in setup.sh and in CMakePresets.json: change all three together.

$ErrorActionPreference = 'Stop'

$QtVersion = '6.10.3'
$Root = Split-Path -Parent $PSScriptRoot
$QtRoot = if ($env:QT_ROOT) { $env:QT_ROOT } else { Join-Path $Root '.qt' }
$QtDir = Join-Path $QtRoot "$QtVersion\msvc2022_64"

if (Test-Path (Join-Path $QtDir 'lib\cmake\Qt6Widgets')) {
    Write-Host "Qt $QtVersion already installed at $QtDir"
    exit 0
}
if (-not (Get-Command uvx -ErrorAction SilentlyContinue)) {
    Write-Error 'uv is required. Install it from https://docs.astral.sh/uv/ and run this script again.'
}

& uvx --from aqtinstall aqt install-qt windows desktop $QtVersion win64_msvc2022_64 -O $QtRoot --archives qtbase
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Qt $QtVersion installed at $QtDir"
