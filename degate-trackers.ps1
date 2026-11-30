$ErrorActionPreference='Stop'
$root = "C:\Users\tilto\OneDrive - Paramount Residential Mortgage Group, Inc\AI\Claude Code"
$utf8 = New-Object System.Text.UTF8Encoding($false)

$gaCmt     = '<!-- GA4 is consent-gated: loaded by assets/scripts.js only after the visitor accepts the cookie banner -->'
$clarityCmt= '<!-- Microsoft Clarity is consent-gated: loaded by assets/scripts.js only after the visitor accepts the cookie banner -->'
$chatCmt   = '<!-- LeadConnector chat is consent-gated: loaded by assets/scripts.js only after the visitor accepts the cookie banner -->'

# Regex patterns
$gaPat = '(?s)(?:<!--\s*Google tag[^>]*-->\s*)?<script async src="https://www\.googletagmanager\.com/gtag/js\?id=G-WR3RYEFCLH"></script>\s*<script>.*?gtag\(\s*''config''\s*,\s*''G-WR3RYEFCLH''\s*\);?\s*</script>'
$clarityPat = '(?s)<script type="text/javascript">var CLARITY_ID="x6x6ms7kdb";.*?</script>'
$chatPat = '(?s)<chat-widget location-id="1ge3bWACNVbawJ5kMqmu".*?</chat-widget>\s*<script src="https://widgets\.leadconnectorhq\.com/loader\.js"[^>]*></script>'

$files = @('build-pages.ps1','partials-footer.html','index.html','meet-the-team.html','first-time-buyer.html')
foreach ($name in $files) {
  $path = Join-Path $root $name
  $t = [System.IO.File]::ReadAllText($path)
  $orig = $t
  $t = [regex]::Replace($t, $gaPat, $gaCmt)
  $t = [regex]::Replace($t, $clarityPat, $clarityCmt)
  $t = [regex]::Replace($t, $chatPat, $chatCmt)
  if ($t -ne $orig) {
    [System.IO.File]::WriteAllText($path, $t, $utf8)
    Write-Output ("de-gated: " + $name)
  } else {
    Write-Output ("NO CHANGE: " + $name)
  }
}
