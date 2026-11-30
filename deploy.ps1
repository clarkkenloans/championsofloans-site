# =====================================================================
# deploy.ps1 - championsofloans.com
# Rebuilds the pages, syncs them into dist\, and deploys dist\ to
# Cloudflare Pages (project "championsofloans", production branch "main").
# Replaces the old build-zip-and-upload-by-hand process.
# Does NOT modify build-pages.ps1.
# Usage:  powershell -ExecutionPolicy Bypass -File deploy.ps1
# =====================================================================
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Set-Location $root

Write-Host "1/3  Building pages..." -ForegroundColor Cyan
powershell -ExecutionPolicy Bypass -File (Join-Path $root 'build-pages.ps1')

Write-Host "2/3  Syncing site files into dist\ ..." -ForegroundColor Cyan
$dist = Join-Path $root 'dist'
if (-not (Test-Path $dist)) { New-Item -ItemType Directory -Path $dist | Out-Null }

# HTML pages (generated + standalone)
Get-ChildItem -Path $root -File -Filter *.html | Copy-Item -Destination $dist -Force

# assets folder (styles, scripts, data) -> dist\assets
Copy-Item -Path (Join-Path $root 'assets') -Destination $dist -Recurse -Force

# Root support files (sitemap, robots, Bing verify, OG image, IndexNow key)
$support = @(
  'sitemap.xml',
  'robots.txt',
  'BingSiteAuth.xml',
  'og-image.png',
  '987823f5885246dc9bd67fb98e881641.txt'   # IndexNow key (public by design)
)
foreach ($f in $support) {
  $p = Join-Path $root $f
  if (Test-Path $p) { Copy-Item -Path $p -Destination $dist -Force }
}

Write-Host "3/3  Deploying to Cloudflare Pages (championsofloans / main)..." -ForegroundColor Cyan
npx --yes wrangler pages deploy dist --project-name championsofloans --branch main

Write-Host "Done. Verify the live site, then submit changed URLs to IndexNow." -ForegroundColor Green
