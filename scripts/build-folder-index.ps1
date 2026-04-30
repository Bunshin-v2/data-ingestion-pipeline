param(
  [string]$Root = (Resolve-Path "$PSScriptRoot\..").Path
)

function New-IndexHtml {
  param([string]$Dir)

  $items = Get-ChildItem -LiteralPath $Dir | Sort-Object PSIsContainer, Name
  $rows = @()
  foreach ($item in $items) {
    $kind = if ($item.PSIsContainer) { "folder" } else { "file" }
    $href = $item.Name
    $rows += "<tr><td>$kind</td><td><a href='$href'>$($item.Name)</a></td><td>$([System.Web.HttpUtility]::HtmlEncode($item.LastWriteTime.ToString('u')))</td></tr>"
  }

  $html = @"
<!doctype html>
<html lang='en'>
<head>
<meta charset='utf-8' />
<title>Folder Index - $(Split-Path $Dir -Leaf)</title>
<meta name='viewport' content='width=device-width, initial-scale=1' />
<style>
body {{ font-family: Segoe UI, Arial, sans-serif; background:#0f1115; color:#e8ecf1; margin:2rem; }}
a {{ color:#9dc3ff; }}
table {{ width:100%; border-collapse: collapse; }}
td, th {{ border-bottom:1px solid #2a2e36; padding:.6rem; text-align:left; }}
.card {{ border:1px solid #2a2e36; border-radius:14px; padding:1rem 1.2rem; background:#151923; }}
.muted {{ color:#9aa5b1; }}
</style>
</head>
<body>
<div class='card'>
<h1>$(Split-Path $Dir -Leaf)</h1>
<p class='muted'>Auto-generated folder index.</p>
<table>
<tr><th>Kind</th><th>Name</th><th>Modified</th></tr>
$($rows -join "`n")
</table>
</div>
</body>
</html>
"@

  Set-Content -LiteralPath (Join-Path $Dir "index.html") -Value $html -Encoding UTF8
}

Add-Type -AssemblyName System.Web

Get-ChildItem -LiteralPath $Root -Directory -Recurse | ForEach-Object {
  New-IndexHtml -Dir $_.FullName
}
New-IndexHtml -Dir $Root
Write-Host "Folder indexes generated under $Root"
