# =====================================================================
# deploy.ps1 - championsofloans.com
# Rebuilds the pages, syncs them into dist\, commits the rebuild, and
# deploys dist\ to Cloudflare Pages (project "championsofloans",
# production branch "main"). Committing before the deploy keeps the
# working tree clean so wrangler stops warning about uncommitted changes.
# Commit is LOCAL only - push separately when you want origin in sync.
# Replaces the old build-zip-and-upload-by-hand process.
# Does NOT modify build-pages.ps1.
# Usage:  powershell -ExecutionPolicy Bypass -File deploy.ps1
# =====================================================================
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Set-Location $root

Write-Host "1/4  Building pages..." -ForegroundColor Cyan
powershell -ExecutionPolicy Bypass -File (Join-Path $root 'build-pages.ps1')

Write-Host "2/4  Syncing site files into dist\ ..." -ForegroundColor Cyan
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

# Commit the rebuild so the working tree is clean before wrangler runs.
# git writes progress to stderr; relax ErrorActionPreference around it so
# that normal stderr output does not abort the script.
Write-Host "3/4  Committing rebuilt files..." -ForegroundColor Cyan
$eap = $ErrorActionPreference
$ErrorActionPreference = 'Continue'
if ((git rev-parse --is-inside-work-tree 2>$null) -eq 'true') {
  git add -A 2>&1 | Out-Null
  $pending = @(git status --porcelain 2>$null).Count
  if ($pending -gt 0) {
    git commit -m "Rebuild dist for deploy" 2>&1 | Out-Null
    Write-Host "     Committed $pending changed path(s) locally (not pushed)." -ForegroundColor DarkGray
  } else {
    Write-Host "     Working tree already clean - nothing to commit." -ForegroundColor DarkGray
  }
} else {
  Write-Host "     Not a git repo - skipping commit." -ForegroundColor DarkGray
}
$ErrorActionPreference = $eap

Write-Host "4/4  Deploying to Cloudflare Pages (championsofloans / main)..." -ForegroundColor Cyan
npx --yes wrangler pages deploy dist --project-name championsofloans --branch main

Write-Host "Done. Verify the live site, then submit changed URLs to IndexNow." -ForegroundColor Green
Write-Host "Reminder: the rebuild commit is local - run 'git push' to sync origin." -ForegroundColor DarkYellow
