# Build once on Stop when any .cs or .razor file changed this session.
# On errors or compiler warnings: feed them back to Claude (exit 2), unless this
# stop was already triggered by the hook (stop_hook_active) - then just report
# and let the turn end.
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

$stopActive = $false
try {
    $payload = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $stopActive = [bool]$payload.stop_hook_active
} catch { }

$root = (git rev-parse --show-toplevel 2>$null)
if (-not $root) { exit 0 }

# Skip while the app is running/debugging: the build would fail on locked binaries.
. (Join-Path $PSScriptRoot 'app-running.ps1')
if (Test-AppRunning $root) {
    @{ systemMessage = 'Skipped dotnet format/build: app is running.' } | ConvertTo-Json -Compress
    exit 0
}

$changed = @(git diff HEAD --name-only --diff-filter=ACMR -- '*.cs' '*.razor' 2>$null)
$untracked = @(git ls-files --others --exclude-standard -- '*.cs' '*.razor' 2>$null)
if (-not (@($changed + $untracked | Where-Object { $_ }))) { exit 0 }

$ws = Get-ChildItem $root -Filter *.sln* -File | Select-Object -First 1
if (-not $ws) { $ws = Get-ChildItem $root -Filter *.csproj -File | Select-Object -First 1 }
if (-not $ws) { exit 0 }

Push-Location $root
try {
    $out = dotnet build $ws.FullName --nologo -v q 2>&1
    $code = $LASTEXITCODE
} finally { Pop-Location }

$errors = $out | Select-String -Pattern ': error ' | ForEach-Object { $_.Line.Trim() } | Sort-Object -Unique | Select-Object -First 20
$warnings = $out | Select-String -Pattern ': warning ' | ForEach-Object { $_.Line.Trim() } | Sort-Object -Unique | Select-Object -First 20

if ($code -eq 0 -and -not $warnings) { exit 0 }

$report = @()
if ($errors) { $report += "dotnet build failed:"; $report += $errors }
if ($warnings) { $report += "dotnet build warnings:"; $report += $warnings }
[Console]::Error.WriteLine($report -join "`n")
if ($stopActive) { [Environment]::Exit(0) }
[Environment]::Exit(2)
