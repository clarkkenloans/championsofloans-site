# =====================================================================
# Static page generator for championsofloans.com
# Stitches: shared <head> + header partial + per-page <main> + footer partial
# Usage:  powershell -ExecutionPolicy Bypass -File build-pages.ps1
# Per-page content lives in  src\<slug>.main.html
# Per-page meta lives in the $PAGES table below.
# =====================================================================
$root = "C:\Users\tilto\OneDrive - Paramount Residential Mortgage Group, Inc\AI\Claude Code\championsofloans"
Set-Location $root
$utf8 = New-Object System.Text.UTF8Encoding($false)

function StripFirstComment([string]$s){ return [regex]::Replace($s,'(?s)^\s*<!--.*?-->\s*','') }
$header = StripFirstComment ([System.IO.File]::ReadAllText("$root\partials-header.html"))
$footer = StripFirstComment ([System.IO.File]::ReadAllText("$root\partials-footer.html"))

# slug | title | description | jsonld-extra (raw <script> or empty)
$PAGES = @(
  @{slug='fha-loans'; title='FHA Loans | #ChampionsofLoans Team | PRMG'; desc='FHA loans with the #ChampionsofLoans Team Powered By PRMG Mortgage. 3.5% down, credit from 580, gift funds and DPA allowed. Apply online with Ken Clark Jr. and team.'},
  @{slug='va-loans'; title='VA Loans | #ChampionsofLoans Team | PRMG'; desc='VA loans for veterans and active-duty service members: $0 down for eligible borrowers, no PMI, competitive rates. #ChampionsofLoans Team, PRMG Mortgage.'},
  @{slug='refinance'; title='Refinance Your Mortgage | #ChampionsofLoans Team | PRMG'; desc='Refinance options - lower your payment, shorten your term, or take cash out. Run the numbers and refinance with the #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='conventional-loans'; title='Conventional Loans | #ChampionsofLoans Team | PRMG'; desc='Conventional and conforming loans from 3% down, plus the 2027 conforming loan limits ($855,400 baseline). #ChampionsofLoans Team, PRMG Mortgage.'},
  @{slug='usda-loans'; title='USDA Loans | #ChampionsofLoans Team | PRMG'; desc='USDA $0-down loans for eligible rural and suburban areas nationwide. Flexible credit and competitive terms from the #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='jumbo-loans'; title='Jumbo Loans | #ChampionsofLoans Team | PRMG'; desc='Jumbo and high-balance financing above the 2027 conforming limits ($855,400 baseline in the Sacramento area). #ChampionsofLoans Team, PRMG.'},
  @{slug='renovation-loans'; title='Renovation Loans (FHA 203k, HomeStyle) | #ChampionsofLoans Team | PRMG'; desc='Renovation loans: FHA 203k, Conventional HomeStyle, and VA Alteration. Finance the home and the rehab in one loan. #ChampionsofLoans Team, PRMG.'},
  @{slug='bank-statement-loans'; title='Bank Statement Loans for Self-Employed | #ChampionsofLoans Team | PRMG'; desc='Bank statement loans for self-employed borrowers. Qualify on 12-24 months of deposits, not tax returns. #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='dscr-loans'; title='DSCR Investment Property Loans | PRMG'; desc='DSCR loans for real estate investors - qualify on rental cash flow, not personal income. #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='non-qm'; title='Non-QM Loans | #ChampionsofLoans Team | PRMG'; desc='Non-QM mortgage options for self-employed, investors, and unique income: bank statement, 1099, DSCR, asset-based, and interest-only. PRMG Mortgage.'},
  @{slug='construction-loans'; title='Construction Loans | #ChampionsofLoans Team | PRMG'; desc='Construction and build financing from the #ChampionsofLoans Team Powered By PRMG Mortgage. Talk to a specialist about your project.'},
  @{slug='investment-property-loans'; title='Investment Property Loans | PRMG'; desc='Investment property financing - conventional, DSCR, and portfolio strategies for investors. #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='buy-before-you-sell'; title='Buy Before You Sell | #ChampionsofLoans Team | PRMG'; desc='Buy your next home before selling your current one. Free Buy Before You Sell calculator plus bridge, HELOC, and partner paths. #ChampionsofLoans Team, PRMG.'},
  @{slug='buy-a-home'; title='Buy a Home | #ChampionsofLoans Team | PRMG'; desc='Everything you need to buy a home: pre-approval, loan options, down payment assistance, and calculators from the #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='about'; title='About the Branch | #ChampionsofLoans Team Powered By PRMG Mortgage'; desc='About the #ChampionsofLoans Team Powered By PRMG in Sacramento. Voted Best Mortgage Company in Sacramento (Gold) 2023-2026. Led by Ken Clark Jr., NMLS #225375.'},
  @{slug='contact'; title='Contact | #ChampionsofLoans Team Powered By PRMG Mortgage | Sacramento'; desc='Contact the #ChampionsofLoans Team Powered By PRMG Mortgage in Sacramento. Call (916) 732-2340, visit 1545 River Park Drive, or apply online.'},
  @{slug='reviews'; title='Reviews | #ChampionsofLoans Team Powered By PRMG Mortgage'; desc='5.0 stars across Google reviews. See why the #ChampionsofLoans Team Powered By PRMG Mortgage was voted Best Mortgage Company in Sacramento four years running.'},
  @{slug='faq'; title='Mortgage FAQ | #ChampionsofLoans Team | PRMG'; desc='Answers to common mortgage questions: down payment, credit scores, self-employed loans, DPA, timelines, and more. #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='blog'; title='Mortgage Blog | #ChampionsofLoans Team | PRMG'; desc='Mortgage tips, rate updates, and down payment assistance news from the #ChampionsofLoans Team Powered By PRMG Mortgage in Sacramento.'},
  @{slug='disclosures'; title='Disclosures & Licensing | #ChampionsofLoans Team Powered By PRMG Mortgage'; desc='Full legal, licensing, accessibility, and consent disclosures for the #ChampionsofLoans Team Powered By PRMG Mortgage. PRMG NMLS #75243, Branch NMLS #1858803.'},
  @{slug='calculators'; title='Mortgage Calculators | #ChampionsofLoans Team | PRMG'; desc='Free mortgage calculators: payment, affordability, buying power, and refinance savings. #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='buying-power'; title='Buying Power Calculator | #ChampionsofLoans Team | PRMG'; desc='Estimate your home buying power with our state-aware calculator. See your max purchase price and monthly payment. #ChampionsofLoans Team Powered By PRMG Mortgage.'},
  @{slug='rate-vs-price'; title='Rate vs Price Calculator: Seller Credit & Buydown | PRMG'; desc='Rates went up? See what the same payment buys at today''s rate, what the higher rate costs each month, and how a seller credit or discount points can buy the rate back down permanently.'},
  @{slug='dpa-finder'; title='Down Payment Assistance Finder | Sacramento | PRMG'; desc='Free 2-minute California down payment assistance check: CalHFA, GSFA, Chenoa, and city programs. No credit pull. #ChampionsofLoans Team, PRMG.'},
  @{slug='mortgage-advisor-sacramento'; title='Mortgage Advisor in Sacramento, CA | #ChampionsofLoans Team | PRMG'; desc='Local Sacramento mortgage advisors. FHA, VA, down payment assistance, jumbo, and refinance. Voted Best Mortgage Company in Sacramento (Gold) 2023-2026. PRMG Mortgage.'},
  @{slug='mortgage-advisor-roseville'; title='Mortgage Advisor in Roseville, CA | #ChampionsofLoans Team | PRMG'; desc='Roseville mortgage advisors with the #ChampionsofLoans Team Powered By PRMG Mortgage. FHA, VA, DPA, jumbo, and refinance in Placer County.'},
  @{slug='mortgage-advisor-elk-grove'; title='Mortgage Advisor in Elk Grove, CA | #ChampionsofLoans Team | PRMG'; desc='Elk Grove mortgage advisors with the #ChampionsofLoans Team Powered By PRMG Mortgage. First-time buyer programs, FHA, VA, and down payment assistance.'},
  @{slug='mortgage-advisor-folsom'; title='Mortgage Advisor in Folsom, CA | #ChampionsofLoans Team | PRMG'; desc='Folsom mortgage advisors with the #ChampionsofLoans Team Powered By PRMG Mortgage. FHA, VA, jumbo, and refinance in El Dorado and Sacramento counties.'},
  @{slug='mortgage-advisor-woodland'; title='Mortgage Advisor in Woodland, CA | #ChampionsofLoans Team | PRMG'; desc='Woodland mortgage advisors with the #ChampionsofLoans Team Powered By PRMG Mortgage. FHA, VA, USDA, and down payment assistance in Yolo County.'},
  @{slug='mortgage-advisor-davis'; title='Mortgage Advisor in Davis, CA | #ChampionsofLoans Team | PRMG'; desc='Davis mortgage advisors with the #ChampionsofLoans Team Powered By PRMG Mortgage. First-time buyer, FHA, VA, jumbo, and refinance in Yolo County.'},
  @{slug='dpa-sacramento-county'; title='Sacramento County Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment assistance for Sacramento County buyers: CalHFA MyHome, Dream For All, GSFA, Chenoa, and local SHRA options. Check your eligibility free.'},
  @{slug='dpa-placer-county'; title='Placer County Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment help for Placer County buyers in Roseville, Rocklin, Lincoln, and Auburn: CalHFA, GSFA, Chenoa, and USDA. Check your eligibility free.'},
  @{slug='dpa-el-dorado-county'; title='El Dorado County Down Payment Assistance 2026 | PRMG'; desc='Down payment help for El Dorado County buyers in EDH, Placerville, and Cameron Park: CalHFA, GSFA, Chenoa, and USDA rural. Check eligibility free.'},
  @{slug='calhfa-dream-for-all'; title='CalHFA Dream For All: Prepare for the Next Round | PRMG'; desc='How the CalHFA Dream For All shared appreciation loan works, who qualifies, and the exact steps to be ready when the next lottery round opens. Sacramento lender.'},
  @{slug='calhfa-myhome'; title='CalHFA MyHome Assistance Program Explained | PRMG'; desc='How CalHFA MyHome down payment assistance works: the deferred second loan, eligibility, income limits, and how to pair it with an FHA or conventional loan.'},
  @{slug='dpa-yolo-county'; title='Yolo County Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment help for Yolo County buyers in Woodland, Davis, West Sacramento, and Winters: CalHFA, GSFA, Chenoa, and USDA rural. Check eligibility free.'},
  @{slug='gsfa-platinum-vs-calhfa-myhome'; title='GSFA Platinum vs CalHFA MyHome: Which DPA Wins? | PRMG'; desc='GSFA Platinum vs CalHFA MyHome compared: first-time rules, grant vs deferred loan, income limits, amounts, and how to choose the right down payment assistance.'},
  @{slug='how-much-to-buy-a-home-sacramento'; title='How Much to Buy a Home in Sacramento in 2026 | PRMG'; desc='The honest breakdown of what you need to buy a home in Sacramento: down payment, closing costs, and reserves, and which programs can cover most of it.'},
  @{slug='dpa-elk-grove'; title='Elk Grove Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment help for Elk Grove buyers: the city Homebuyer Assistance Program plus CalHFA, GSFA, Chenoa, and Sacramento County options. Check eligibility free.'},
  @{slug='dpa-citrus-heights'; title='Citrus Heights Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment help for Citrus Heights buyers: the city first-time buyer program, SHRA, CalHFA, GSFA, and Chenoa. Check your eligibility free.'},
  @{slug='dpa-roseville'; title='Roseville Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment help for Roseville buyers: City of Roseville ownership programs, Placer County assistance, CalHFA, GSFA, and Chenoa. Check eligibility free.'},
  @{slug='dpa-folsom'; title='Folsom Down Payment Assistance (2026 Guide) | PRMG'; desc='Down payment help for Folsom buyers: CalHFA, GSFA, Chenoa, and Sacramento County options for a higher-priced market. Check your eligibility free.'},
  @{slug='sacramento-sellers-price-vs-financing'; title='Sacramento Sellers: Price Cut vs Rate Buydown | PRMG'; desc='Before cutting your Sacramento home price, compare it with a seller credit, a permanent buydown, and a 2-1 buydown. See what a $10,000 budget does for buyers.'; ogimage='assets/blog-price-vs-financing.webp'},
  @{slug='nj-sellers-price-vs-payment'; title='New Jersey Sellers: Price Cut vs Rate Buydown | PRMG'; desc='Before reducing your New Jersey home price, compare it with a seller credit and rate buydowns. A $400,000 Burlington County example, with taxes factored in.'; ogimage='assets/blog-nj-price-vs-payment.webp'}
)

# ---------- Structured data (JSON-LD) engine ----------
$BIZ = 'https://championsofloans.com/#business'
$CITYINFO = @{
 'mortgage-advisor-sacramento'=@{city='Sacramento';lat=38.5816;lng=-121.4944};
 'mortgage-advisor-roseville'=@{city='Roseville';lat=38.7521;lng=-121.2880};
 'mortgage-advisor-elk-grove'=@{city='Elk Grove';lat=38.4088;lng=-121.3716};
 'mortgage-advisor-folsom'=@{city='Folsom';lat=38.6779;lng=-121.1761};
 'mortgage-advisor-woodland'=@{city='Woodland';lat=38.6785;lng=-121.7733};
 'mortgage-advisor-davis'=@{city='Davis';lat=38.5449;lng=-121.7405}
}
$LOANNAMES = @{
 'fha-loans'='FHA Loans';'va-loans'='VA Loans';'usda-loans'='USDA Loans';'conventional-loans'='Conventional Loans';
 'jumbo-loans'='Jumbo Loans';'renovation-loans'='Renovation Loans';'bank-statement-loans'='Bank Statement Loans';
 'dscr-loans'='DSCR Loans';'non-qm'='Non-QM Loans';'construction-loans'='Construction Loans';
 'investment-property-loans'='Investment Property Loans';'refinance'='Mortgage Refinance';'buy-before-you-sell'='Buy Before You Sell'
}
function Bc($name,$url){ @{ '@type'='BreadcrumbList'; itemListElement=@(
  @{'@type'='ListItem';position=1;name='Home';item='https://championsofloans.com/'},
  @{'@type'='ListItem';position=2;name=$name;item=$url} ) } }
function Get-PageSchema($slug,$title){
  $url = "https://championsofloans.com/$slug.html"
  $place='Sacramento, CA'; $icbm='38.6004;-121.4353'; $graph=@()
  if($CITYINFO.ContainsKey($slug)){
    $ci=$CITYINFO[$slug]; $place=$ci.city+', CA'; $icbm=("{0};{1}" -f $ci.lat,$ci.lng)
    $nm='Mortgage Advisor in '+$ci.city
    $graph += (Bc $nm $url)
    $graph += @{'@type'='Service';serviceType='Mortgage lender';name=($nm+', CA');url=$url;
      areaServed=@{'@type'='City';name=($ci.city+', CA')};
      provider=@{'@type'='FinancialService';'@id'=$BIZ;name='#ChampionsofLoans Team Powered By PRMG Mortgage';telephone='+1-916-732-2340'}}
  } elseif($LOANNAMES.ContainsKey($slug)){
    $ln=$LOANNAMES[$slug]; $graph += (Bc $ln $url)
    $graph += @{'@type'='Service';serviceType=$ln;name=$ln;url=$url;
      areaServed=@{'@type'='Country';name='United States'};
      provider=@{'@type'='FinancialService';'@id'=$BIZ;name='#ChampionsofLoans Team Powered By PRMG Mortgage';telephone='+1-916-732-2340'}}
  } elseif($slug -eq 'faq'){
    $graph += (Bc 'FAQ' $url)
    $graph += @{'@type'='FAQPage';mainEntity=@(
      @{'@type'='Question';name='Where does the #ChampionsofLoans Team lend?';acceptedAnswer=@{'@type'='Answer';text='We lend nationwide. PRMG is licensed in 49 states plus Washington, DC - everywhere except New York. Our home branch is in Sacramento, California, and most clients work with us remotely.'}},
      @{'@type'='Question';name='Do you have a local office and can I meet in person?';acceptedAnswer=@{'@type'='Answer';text='Yes. Our branch is at 1545 River Park Drive, Suite 400, Sacramento, CA 95815, open weekdays 8:00 AM to 5:00 PM. Call (916) 732-2340. Out-of-area clients are served remotely nationwide.'}},
      @{'@type'='Question';name='What areas around Sacramento do you serve?';acceptedAnswer=@{'@type'='Answer';text='The greater Sacramento region including Sacramento, Roseville, Elk Grove, Folsom, Woodland, and Davis, plus Placer, El Dorado, Yolo, Solano, Sutter, Yuba, and San Joaquin counties, and buyers nationwide.'}},
      @{'@type'='Question';name='How much money do you actually need to buy a home?';acceptedAnswer=@{'@type'='Answer';text='FHA allows as little as 3.5% down, conventional first-time buyer loans start at 3%, and VA or USDA can be $0 down for eligible borrowers. Down payment assistance programs may cover much of the down payment plus part of closing costs.'}},
      @{'@type'='Question';name='What credit score do I need for a mortgage?';acceptedAnswer=@{'@type'='Answer';text='FHA can start as low as 580 with 3.5% down. Conventional loans typically want 620 or higher, and the VA itself does not set a minimum credit score; lender requirements vary. We can review your profile and point out general steps that may help your credit over time. Results vary by individual and are not guaranteed.'}},
      @{'@type'='Question';name='What is down payment assistance and do I qualify?';acceptedAnswer=@{'@type'='Answer';text='DPA is a set of state, county, city, and lender-funded programs that help cover down payment and closing costs. Eligibility depends on income, location, credit, and first-time buyer status. Use our free DPA Finder to search 200+ programs by your area.'}},
      @{'@type'='Question';name='Can I qualify for a mortgage if I am self-employed?';acceptedAnswer=@{'@type'='Answer';text='Yes. Bank statement loans (12 to 24 months of deposits), 1099-only programs, DSCR loans, P and L only, and asset-based options let self-employed borrowers qualify without traditional tax-return income.'}},
      @{'@type'='Question';name='What is the 2027 conforming loan limit in the Sacramento area?';acceptedAnswer=@{'@type'='Answer';text='For 2027, the baseline one-unit conforming loan limit is $855,400, which applies in Sacramento, Placer, El Dorado, and Yolo counties. Higher-cost counties scale up to a national ceiling of $1,283,100. The limit applies to the loan amount you borrow, not the purchase price. Loan amounts above the county limit move into high-balance or jumbo financing. In New Jersey, where PRMG also lends in all 21 counties, the limit is $855,400 in most counties and $1,224,750 in the twelve New York metro high-cost counties. PRMG is applying the 2027 limits early, effective November 25, 2026, subject to applicable program guidelines, ahead of the January 1, 2027 agency delivery date. FHA limits are set separately by HUD.'}},
      @{'@type'='Question';name='How do VA loans work and who qualifies?';acceptedAnswer=@{'@type'='Answer';text='VA loans are for eligible veterans, active-duty service members, and many surviving spouses, often with $0 down and no monthly mortgage insurance. Most include a one-time funding fee, waived for those with a service-connected disability, and the benefit can be reused.'}},
      @{'@type'='Question';name='How long does the mortgage process take?';acceptedAnswer=@{'@type'='Answer';text='Pre-approval is often available the same business day. From accepted offer to closing typically ranges from approximately three to six weeks depending on loan program, appraisal turn time, contingency periods, third-party turn times, and how quickly documents are returned. Timelines depend on multiple parties and are not guaranteed.'}},
      @{'@type'='Question';name='Should I buy now or wait for lower rates?';acceptedAnswer=@{'@type'='Answer';text='It depends on the math. When rates drop, prices typically rise as more buyers compete, so waiting can mean a similar payment while missing appreciation and equity. Use our Buy Now vs Wait calculator to model your scenario.'}}
    )}
  } elseif($slug -eq 'contact'){
    $graph += (Bc 'Contact' $url)
    $graph += @{'@type'='FinancialService';'@id'=$BIZ;name='#ChampionsofLoans Team Powered By PRMG Mortgage';telephone='+1-916-732-2340';email='KClarkJr@prmg.net';url='https://championsofloans.com/';
      address=@{'@type'='PostalAddress';streetAddress='1545 River Park Drive, Suite 400';addressLocality='Sacramento';addressRegion='CA';postalCode='95815';addressCountry='US'};
      geo=@{'@type'='GeoCoordinates';latitude=38.6004;longitude=-121.4353};
      openingHoursSpecification=@{'@type'='OpeningHoursSpecification';dayOfWeek=@('Monday','Tuesday','Wednesday','Thursday','Friday');opens='08:00';closes='17:00'}}
  } elseif($slug -eq 'reviews'){
    $graph += (Bc 'Reviews' $url)
    $graph += @{'@type'='FinancialService';'@id'=$BIZ;name='#ChampionsofLoans Team Powered By PRMG Mortgage';url='https://championsofloans.com/';
      aggregateRating=@{'@type'='AggregateRating';ratingValue='5.0';bestRating='5';worstRating='1';ratingCount='97';reviewCount='97'}}
  } else {
    $pn=($title -split '\|')[0].Trim(); $graph += (Bc $pn $url)
    $graph += @{'@type'='WebPage';name=$pn;url=$url;isPartOf=@{'@id'='https://championsofloans.com/#website'};about=@{'@id'=$BIZ}}
  }
  $json = (@{'@context'='https://schema.org';'@graph'=$graph} | ConvertTo-Json -Depth 15 -Compress)
  return @{ jsonld=('<script type="application/ld+json">'+$json+'</script>'); place=$place; icbm=$icbm }
}

$built = 0; $skipped = @()
foreach($p in $PAGES){
  $slug = $p.slug
  $mainFile = "$root\src\$slug.main.html"
  if(-not (Test-Path $mainFile)){ $skipped += $slug; continue }
  $main = [System.IO.File]::ReadAllText($mainFile)
  $sd = Get-PageSchema $slug $p.title
  $jsonld = $sd.jsonld; $geoPlace = $sd.place; $icbm = $sd.icbm
  $ogimg = if($p.ogimage){ "https://championsofloans.com/$($p.ogimage)" } else { 'https://championsofloans.com/og-image.png' }
  $head = @"
<!DOCTYPE html>
<html lang="en-US">
<head>
<!-- GA4 is consent-gated: loaded by assets/scripts.js only after the visitor accepts the cookie banner -->
<meta charset="UTF-8" /><meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>$($p.title)</title>
<meta name="description" content="$($p.desc)" />
<link rel="canonical" href="https://championsofloans.com/$slug.html" />
<meta name="robots" content="index, follow, max-image-preview:large" />
<meta name="geo.region" content="US-CA" /><meta name="geo.placename" content="$geoPlace" /><meta name="ICBM" content="$icbm" />
<meta property="og:title" content="$($p.title)" /><meta property="og:description" content="$($p.desc)" /><meta property="og:type" content="website" /><meta property="og:url" content="https://championsofloans.com/$slug.html" /><meta property="og:image" content="$ogimg" />
<meta name="twitter:card" content="summary_large_image" /><meta name="twitter:image" content="$ogimg" />
<link rel="icon" href="https://www.prmg.net/wp-content/uploads/2022/11/cropped-PRMG-Social-Share-Affinity-Logo-Full-Color-32x32.png" sizes="32x32" />
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />
<link rel="stylesheet" href="assets/styles.css?v=3" />
$jsonld
<!-- Microsoft Clarity is consent-gated: loaded by assets/scripts.js only after the visitor accepts the cookie banner -->
</head>
<body>
"@
  $full = $head + "`n" + $header + "`n<main>`n" + $main + "`n</main>`n" + $footer + "`n</body>`n</html>`n"
  [System.IO.File]::WriteAllText("$root\$slug.html", $full, $utf8)
  $built++
}
"Built $built pages."
if($skipped.Count){ "Skipped (no src\<slug>.main.html yet): " + ($skipped -join ', ') }
