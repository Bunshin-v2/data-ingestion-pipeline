param()
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Launching workspace: 04_execute"
Write-Host "Read CONTEXT.md and CHECKLIST.md before acting."
Set-Location $here
