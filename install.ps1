<#
.SYNOPSIS
  Installs or updates Deskly on Windows.
.DESCRIPTION
  Downloads the latest release from GitHub, extracts it to the extension folder and opens
  chrome://extensions, where the extension has to be loaded (first time) or reloaded.
.PARAMETER Path
  Extension folder. Its contents are replaced by the release.
  Default: %LOCALAPPDATA%\Deskly\extension
.PARAMETER NoBrowser
  Do not open Chrome when finished.
.EXAMPLE
  irm https://raw.githubusercontent.com/ImDennTV/Deskly/main/install.ps1 | iex
#>
param(
  [string]$Path = (Join-Path $env:LOCALAPPDATA 'Deskly\extension'),
  [switch]$NoBrowser
)

$ErrorActionPreference = 'Stop'
$repo = 'ImDennTV/Deskly'
$headers = @{ 'User-Agent' = 'deskly-install' }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$rel = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest" -Headers $headers
$asset = $rel.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1
if (-not $asset) { throw 'The latest release has no zip file.' }

$tmp = Join-Path $env:TEMP ("deskly-install-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $tmp | Out-Null
try {
  $zip = Join-Path $tmp $asset.name
  Write-Host "Downloading $($asset.name)..."
  Invoke-WebRequest $asset.browser_download_url -OutFile $zip -Headers $headers

  $out = Join-Path $tmp 'x'
  Expand-Archive $zip -DestinationPath $out
  if (-not (Test-Path (Join-Path $out 'manifest.json'))) { throw 'manifest.json not found in the zip.' }

  New-Item -ItemType Directory -Force $Path | Out-Null
  robocopy $out $Path /MIR /NFL /NDL /NJH /NJS /NP | Out-Null
  if ($LASTEXITCODE -ge 8) { throw "Copy failed (robocopy $LASTEXITCODE)." }
} finally {
  Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Deskly $($rel.tag_name) is in $Path" -ForegroundColor Green
Write-Host 'In chrome://extensions, click Reload on the Deskly card.'
Write-Host 'First time: turn on Developer mode, click Load unpacked and select that folder.'

$chrome = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe' -ErrorAction SilentlyContinue).'(default)'
if (-not $NoBrowser) {
  if ($chrome -and (Test-Path $chrome)) { Start-Process $chrome 'chrome://extensions' }
  else { Write-Host 'Open chrome://extensions manually.' }
}
