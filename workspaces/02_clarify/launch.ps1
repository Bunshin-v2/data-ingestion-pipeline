param()
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Launching workspace: 02_clarify"
Write-Host "Read CONTEXT.md and CHECKLIST.md before acting."
Set-Location $here
