# Installs the setup for this user, starts the app, and removes it again. Passes when the app has
# saved its first dashboard and nothing is left of it. Not for a computer where the app is in use.
#
#     pwsh -File examples/dashboard/packaging/check.ps1 <the setup>

param([Parameter(Mandatory)][string]$Setup)
$ErrorActionPreference = 'Stop'

$data = Join-Path ([IO.Path]::GetTempPath()) "mirante-example-$PID"
$folder = Join-Path $env:LOCALAPPDATA 'Programs\Mirante Dashboard Example'
$link = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Mirante Dashboard Example.lnk'
$silent = '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART'
if (Test-Path $folder) { throw "It is installed already: $folder" }

$setupRun = Start-Process $Setup -ArgumentList $silent -Wait -PassThru
if ($setupRun.ExitCode -ne 0) { throw "The setup ended with $($setupRun.ExitCode)" }
# The runner has the compiler's runtime, and the app would start there without its own.
foreach ($file in 'bin\Qt6Widgets.dll', 'bin\vcruntime140.dll', 'bin\msvcp140.dll', 'licenses\qt.txt') {
    if (-not (Test-Path (Join-Path $folder $file))) { throw "The setup did not install $file" }
}
if (-not (Test-Path $link)) { throw 'The setup made no entry in the Start menu' }

New-Item -ItemType Directory $data | Out-Null
$app = Start-Process (Join-Path $folder 'bin\mirante_dashboard_example.exe') -ArgumentList "`"$data`"" -PassThru
$starts = $false
foreach ($second in 1..60) {
    if ($app.HasExited) { throw "The app ended with $($app.ExitCode)" }
    if (Get-ChildItem $data -Filter *.json -Recurse) { $starts = $true; break }
    Start-Sleep -Seconds 1
}
Stop-Process -Id $app.Id
$app.WaitForExit()
Remove-Item -Recurse $data
if (-not $starts) { throw 'The app did not start' }

# The uninstaller goes on in a copy of itself after its first process has ended.
Start-Process (Join-Path $folder 'unins000.exe') -ArgumentList $silent -Wait
foreach ($second in 1..30) {
    if (-not (Test-Path $folder)) { break }
    Start-Sleep -Seconds 1
}
if ((Test-Path $folder) -or (Test-Path $link)) { throw 'The uninstaller left files behind' }
Write-Host 'The setup installs the app, which starts, and removes it again.'
