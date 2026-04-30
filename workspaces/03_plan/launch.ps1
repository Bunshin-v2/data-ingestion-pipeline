param()
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Launching workspace: 03_plan"
Write-Host "Read CONTEXT.md and CHECKLIST.md before acting."
Set-Location $here
