$ErrorActionPreference = "Stop"

# Resolve USB drive root (where this script lives)
$OH_ROOT = Split-Path -Parent $MyInvocation.MyCommand.Path

# Redirect all user data to USB drive
$env:OPENHUMAN_WORKSPACE = Join-Path $OH_ROOT "data"

# Ensure data directory exists
if (-not (Test-Path $env:OPENHUMAN_WORKSPACE)) {
    New-Item -ItemType Directory -Path $env:OPENHUMAN_WORKSPACE -Force | Out-Null
}

# Optional: set log level
# $env:OPENHUMAN_VERBOSE = "1"

Write-Host ""
Write-Host "  OpenHuman Portable"
Write-Host "  Data: $env:OPENHUMAN_WORKSPACE"
Write-Host ""

# Launch
$binPath = Join-Path $OH_ROOT "bin\OpenHuman.exe"
Start-Process -FilePath $binPath

Write-Host "  Started. You can close this window."
Start-Sleep -Seconds 2
