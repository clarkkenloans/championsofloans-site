$ErrorActionPreference='Stop'
$root = "C:\Users\tilto\OneDrive - Paramount Residential Mortgage Group, Inc\AI\Claude Code"
$utf8 = New-Object System.Text.UTF8Encoding($false)

# ---- Canonical NEW pieces ----
$ehoImg = '<img class="ehl-logo" src="https://storage.googleapis.com/instapage-user-media/afb4e2f7/65993550-0-2026-06-17-12-46-18.png" alt="Equal Housing Opportunity Lender" loading="lazy" />'

$bannerText = '<div class="cookie-consent-text"><strong>&#127850; Your privacy choices &amp; consent.</strong><br/>This site uses cookies, analytics (Google Analytics, Microsoft Clarity), session/heatmap tools, and live chat that may record your IP address, device, and site activity, which California law (CIPA, Cal. Penal Code &sect;&sect; 630-638.51) may treat as a "pen register" or "trap and trace" device. By clicking <strong>Accept</strong> you give your express prior consent. Click <strong>Decline</strong> to opt out of non-essential tracking. See our <a href="https://www.prmg.net/privacy-policy/" target="_blank" rel="noopener">privacy policy</a>.</div>'

$cipaPara = '<p class="legal" style="margin-top:10px;"><strong>California Notice of Consent to Tracking Technologies (CIPA, Cal. Penal Code &sect;&sect; 630-638.51):</strong> This website uses cookies, web beacons, analytics (including Google Analytics and Microsoft Clarity), session and heatmap tools, and live-chat technology that may automatically record your IP address, device identifiers, general location, and how you interact with this site. These technologies, and the third-party service providers that operate them on our behalf, may be considered a "pen register" or "trap and trace" device. By clicking "Accept" on our cookie banner or by continuing to use this website, you give your express prior consent to the installation and use of these technologies and to the collection, recording, sharing, and processing of this information by PRMG and its service providers. If you do not consent, please select "Decline" in the banner or discontinue use of this site. For details, see our <a href="https://www.prmg.net/privacy-policy/" target="_blank" rel="noopener">Privacy Policy</a>.</p>'

# Full disclosure stack used to upgrade SHORT-footer pages (replaces their single short legal paragraph)
$fullStack = @'
<p class="legal" style="margin-top:14px;"><strong>Informational Use Only:</strong> All calculators, rate estimates, loan scenarios, payment estimates, affordability tools, and assistance program lookups on this website are provided for informational and educational purposes only. They are not a commitment to lend, a guarantee of any rate or term, or a substitute for full underwriting review. Actual loan amounts, rates, terms, fees, APR, mortgage insurance, taxes, and program eligibility are subject to verification of income, employment, assets, credit history, property appraisal, title review, and underwriter approval. Results may vary materially from estimates shown. For a personalized scenario, contact the branch directly.</p>
    <p class="legal" style="margin-top:10px;"><strong>Not a Commitment to Lend:</strong> Receipt of an application does not represent an approval for financing or interest rate guarantee. Restrictions may apply. All information provided is subject to change without notice. Programs, rates, and terms shown may not be available in all states.</p>
    <p class="legal" style="margin-top:10px;"><strong>State Licensing:</strong> PRMG is licensed in 49 states plus Washington, DC, and by the U.S. Department of Housing and Urban Development (HUD). AZ Mortgage Banker License #910387. Licensed by the Department of Financial Protection and Innovation under the California Residential Mortgage Lending Act. Licensed by the New Jersey Department of Banking and Insurance. Ohio Residential Mortgage Lending Act Certificate of Registration #MB.804171.000. Rhode Island Licensed Lender. For a complete list of licenses, visit <a href="https://www.prmg.net/licenses/" target="_blank" rel="noopener">prmg.net/licenses</a>.</p>
    <p class="legal" style="margin-top:10px;"><strong>NEW YORK:</strong> This site is not authorized by the New York State Department of Financial Services. No mortgage solicitation activity or loan applications for properties located in the State of New York can be facilitated through this site.</p>
    <p class="legal" style="margin-top:10px;"><strong>Equal Housing Opportunity:</strong> PRMG is an Equal Housing Opportunity Lender. As prohibited by federal law, we do not engage in business practices that discriminate on the basis of race, color, religion, national origin, sex, marital status, age (provided the applicant has the capacity to enter into a binding contract), because all or part of the applicant's income is derived from any public assistance program, or because the applicant has, in good faith, exercised any right under the Consumer Credit Protection Act.</p>
    <p class="legal" style="margin-top:10px;"><strong>Accessibility:</strong> This website is committed to compliance with the Web Content Accessibility Guidelines 2.1 (WCAG 2.1) at the AA Level, published by the World Wide Web Consortium (W3C). If you experience difficulty accessing any content, please contact the branch at <a href="tel:9167322340">(916) 732-2340</a> or <a href="mailto:KClarkJr@prmg.net">KClarkJr@prmg.net</a>.</p>
    <p class="legal" style="margin-top:10px;"><strong>Communication Consent:</strong> By submitting your information through any form on this site, you consent to be contacted by the #ChampionsofLoans Team of PRMG by phone, SMS text, or email, including via automated technology, at the contact information you provide. Consent is not required as a condition of purchasing any goods or services. Standard message and data rates may apply. Reply STOP to opt out of text messages at any time.</p>
    __CIPA__
    <p class="legal" style="margin-top:10px;">For foreclosure alternatives, <a href="https://policies.loanadministration.com/loan_assistance" target="_blank" rel="noopener">click here</a>.</p>
'@
$fullStack = $fullStack.Replace('__CIPA__', $cipaPara)

$files = @('index.html','meet-the-team.html','first-time-buyer.html','partials-footer.html')
foreach ($name in $files) {
  $path = Join-Path $root $name
  $t = [System.IO.File]::ReadAllText($path)

  # A. EHO svg -> img
  $t = [regex]::Replace($t, '(?s)<svg class="ehl-logo".*?</svg>', $ehoImg)

  # B. cookie banner text -> new CIPA-aware text
  $t = [regex]::Replace($t, '(?s)<div class="cookie-consent-text">.*?</div>', $bannerText)

  # C. disclosures
  if ($t -match 'PRMG is licensed in 49 states plus DC') {
    # SHORT footer -> replace the single short legal paragraph with the full comprehensive stack
    $t = [regex]::Replace($t, '(?s)<p class="legal" style="margin-top:10px;">PRMG is licensed in 49 states plus DC.*?</p>', $fullStack)
  } elseif ($t -notmatch 'California Notice of Consent to Tracking') {
    # COMPREHENSIVE footer (index) -> insert CIPA paragraph before the foreclosure paragraph
    $t = [regex]::Replace($t, '(?s)(<p class="legal"[^>]*>\s*For foreclosure alternatives)', ($cipaPara + "`r`n      " + '$1'), 1)
  }

  [System.IO.File]::WriteAllText($path, $t, $utf8)
  Write-Output ("Updated: " + $name)
}
Write-Output "Footer disclosures + CIPA + EHO logo applied."
