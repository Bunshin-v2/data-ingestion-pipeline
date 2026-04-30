param()
Write-Host "Bootstrap starting..."
Write-Host "1. Generating folder indexes"
& (Join-Path $PSScriptRoot "build-folder-index.ps1")
Write-Host "2. Open site/index.html after review"
Write-Host "3. Wire wezterm/wezterm.lua into your local WezTerm config"
