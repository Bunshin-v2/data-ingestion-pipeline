# Windows-first shell profile for the Agentic OS
Set-Alias ll Get-ChildItem
function goto-root { Set-Location "$PSScriptRoot\.." }
function mission { param([string]$Name) $env:MISSION = $Name; Write-Host "MISSION=$Name" }
function risk { param([string]$Level) $env:RISK = $Level; Write-Host "RISK=$Level" }
function stage { param([string]$Stage) $env:STAGE = $Stage; Write-Host "STAGE=$Stage" }
function open-site { Start-Process (Join-Path "$PSScriptRoot\.." "site\index.html") }
function run-index { & (Join-Path "$PSScriptRoot\.." "scripts\build-folder-index.ps1") }
Write-Host "Claude-Centric Agentic OS profile loaded."
