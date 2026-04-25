param(
    [string]$Preset = "Windows Desktop",
    [string]$Output = "build/windows/EntertainmentDev.exe"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

if (-not (Test-Path "export_presets.cfg")) {
    throw "export_presets.cfg not found. Cannot export without preset."
}

$checkOutput = & "$PSScriptRoot/check_godot.ps1" 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Error $checkOutput
    exit 1
}

$foundLine = $checkOutput | Where-Object { $_ -like "FOUND=*" } | Select-Object -First 1
$godotExe = $foundLine -replace "^FOUND=", ""
if (-not $godotExe) {
    throw "Could not resolve Godot executable from check_godot.ps1 output."
}

New-Item -ItemType Directory -Force -Path "build/windows" | Out-Null

Write-Output "Using Godot: $godotExe"
& $godotExe --headless --path . --export-release "$Preset" "$Output"
if ($LASTEXITCODE -ne 0) {
    throw "Export failed. Check preset name, templates, and Godot version."
}

Write-Output "Build succeeded: $Output"
