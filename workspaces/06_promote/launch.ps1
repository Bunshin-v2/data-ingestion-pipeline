param()
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Launching workspace: 06_promote"
Write-Host "Read CONTEXT.md and CHECKLIST.md before acting."
Set-Location $here
