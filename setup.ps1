#Requires -Version 5.1
# Windows entry point. Keep the real logic in windows/setup.ps1.
# Usage: pwsh -ExecutionPolicy Bypass -File .\setup.ps1
& (Join-Path $PSScriptRoot 'windows\setup.ps1') @args
exit $LASTEXITCODE
