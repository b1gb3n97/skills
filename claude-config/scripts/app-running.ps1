# True when a process from this repo's build output or an IIS Express site rooted in
# the repo is running, which would lock binaries and make a build fail.
function Test-AppRunning([string]$root) {
    $root = [IO.Path]::GetFullPath($root).TrimEnd('\')
    $binPattern = [regex]::Escape($root) + '\\.*\\bin\\'
    foreach ($p in Get-CimInstance Win32_Process -ErrorAction SilentlyContinue) {
        $exe = [string]$p.ExecutablePath
        $cmd = [string]$p.CommandLine
        if ($cmd -match 'testhost') { continue }
        if ($exe -match $binPattern -or $cmd -match $binPattern) { return $true }
        if ($p.Name -eq 'iisexpress.exe') {
            # An elevated IIS Express hides its command line; assume it hosts this repo.
            if (-not $cmd -or $cmd.Contains($root)) { return $true }
        }
    }
    return $false
}
