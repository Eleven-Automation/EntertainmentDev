param()

$ErrorActionPreference = "Stop"

$candidates = @("godot", "godot4")
foreach ($cmd in $candidates) {
    try {
        $resolved = Get-Command $cmd -ErrorAction Stop
        $version = & $resolved.Source --version 2>$null
        Write-Output ("FOUND={0}" -f $resolved.Source)
        Write-Output ("VERSION={0}" -f $version)
        exit 0
    } catch {
    }
}

$paths = @(
    "$env:LOCALAPPDATA\Programs\Godot\Godot_v4.exe",
    "C:\Program Files\Godot\Godot_v4.exe"
)

foreach ($path in $paths) {
    if (Test-Path $path) {
        $version = & $path --version 2>$null
        Write-Output ("FOUND={0}" -f $path)
        Write-Output ("VERSION={0}" -f $version)
        exit 0
    }
}

Write-Error "Godot CLI not found. Install Godot 4.x and ensure 'godot' or 'godot4' is on PATH."
exit 1
