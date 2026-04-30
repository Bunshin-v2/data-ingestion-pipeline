param(
  [Parameter(Mandatory=$true)][string]$PathToOpen
)
Set-Location $PathToOpen
Write-Host "Workspace opened: $PathToOpen"
