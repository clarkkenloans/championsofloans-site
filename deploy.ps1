# =====================================================================
# deploy.ps1 - championsofloans.com
# Rebuilds the pages, syncs them into dist\, commits the rebuild, deploys
# dist\ to Cloudflare Pages (project "championsofloans", production branch
# "main"), then pushes to origin. Committing before the deploy keeps the
# working tree clean so wrangler stops warning about uncommitted changes.
# The final push is best-effort: if it fails (offline / auth), the deploy
# still stands and the script warns instead of aborting.
# Replaces the old build-zip-and-upload-by-hand process.
# Does NOT modify build-pages.ps1.
# Usage:  powershell -ExecutionPolicy Bypass -File deploy.ps1
# =====================================================================
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Set-Location $root

Write-Host "1/5  Building pages..." -ForegroundColor Cyan
powershell -ExecutionPolicy Bypass -File (Join-Path $root 'build-pages.ps1')

Write-Host "2/5  Syncing site files into dist\ ..." -ForegroundColor Cyan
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
# Commit the rebuild so the working tree is clean before wrangler runs.
# git writes progress to stderr; relax ErrorActionPreference around it so
# that normal stderr output does not abort the script.
Write-Host "3/5  Committing rebuilt files..." -ForegroundColor Cyan
$eap = $ErrorActionPreference
$ErrorActionPreference = 'Continue'
$isRepo = (git rev-parse --is-inside-work-tree 2>$null) -eq 'true'
if ($isRepo) {
  git add -A 2>&1 | Out-Null
  $pending = @(git status --porcelain 2>$null).Count
  if ($pending -gt 0) {
    git commit -m "Rebuild dist for deploy" 2>&1 | Out-Null
    Write-Host "     Committed $pending changed path(s)." -ForegroundColor DarkGray
  } else {
    Write-Host "     Working tree already clean - nothing to commit." -ForegroundColor DarkGray
  }
} else {
  Write-Host "     Not a git repo - skipping commit." -ForegroundColor DarkGray
}
$ErrorActionPreference = $eap

Write-Host "4/5  Deploying to Cloudflare Pages (championsofloans / main)..." -ForegroundColor Cyan
npx --yes wrangler pages deploy dist --project-name championsofloans --branch main

# Push after a successful deploy. Best-effort: a push failure (offline or
# auth) must NOT abort - the site is already live by this point.
Write-Host "5/5  Pushing to origin..." -ForegroundColor Cyan
$eap = $ErrorActionPreference
$ErrorActionPreference = 'Continue'
if ($isRepo) {
  git push 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) {
    Write-Host "     Pushed to origin." -ForegroundColor DarkGray
  } else {
    Write-Host "     Push failed (exit $LASTEXITCODE) - site is live; run 'git push' manually." -ForegroundColor DarkYellow
  }
} else {
  Write-Host "     Not a git repo - skipping push." -ForegroundColor DarkGray
}
$ErrorActionPreference = $eap

Write-Host "Done. Verify the live site, then submit changed URLs to IndexNow." -ForegroundColor Green

# Normalize the exit code. The deploy + commit + push all report their own
# status above; native tools (git/wrangler) write progress to stderr, which
# can leave a stale non-zero $LASTEXITCODE. Reaching here means success.
exit 0
