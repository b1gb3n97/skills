# Format every .cs file changed this session, once, on Stop.
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
try { [Console]::In.ReadToEnd() | Out-Null } catch { }

$root = (git rev-parse --show-toplevel 2>$null)
if (-not $root) { exit 0 }

# Skip while the app is running/debugging.
. (Join-Path $PSScriptRoot 'app-running.ps1')
if (Test-AppRunning $root) { exit 0 }

$changed = @(git diff HEAD --name-only --diff-filter=ACMR -- '*.cs' 2>$null)
$untracked = @(git ls-files --others --exclude-standard -- '*.cs' 2>$null)
$files = @($changed + $untracked | Sort-Object -Unique | Where-Object { $_ -and (Test-Path (Join-Path $root $_)) })
if (-not $files) { exit 0 }

$ws = Get-ChildItem $root -Filter *.sln* -File | Select-Object -First 1
if (-not $ws) { $ws = Get-ChildItem $root -Filter *.csproj -File | Select-Object -First 1 }
if (-not $ws) { exit 0 }

Push-Location $root
try {
    dotnet format $ws.FullName --include $files --verbosity quiet
    exit $LASTEXITCODE
}
finally { Pop-Location }
