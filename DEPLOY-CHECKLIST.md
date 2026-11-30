# ChampionsofLoans.com — Deployment & SEO Launch Checklist

Branch: #ChampionsofLoans Team Powered By PRMG Mortgage
Branch Manager: Ken Clark Jr. · NMLS #225375 · Branch NMLS #1858803 · PRMG NMLS #75243
Office: 1545 River Park Drive, Suite 400, Sacramento, CA 95815 · (916) 732-2340 · KClarkJr@prmg.net

---

## 1. What to upload (and what NOT to)

Upload these to the website root of championsofloans.com:

```
index.html
about.html              contact.html            reviews.html           faq.html
blog.html               buy-a-home.html         calculators.html       buying-power.html
dpa-finder.html         disclosures.html        first-time-buyer.html  meet-the-team.html
refinance.html          rate-vs-price.html
fha-loans.html          va-loans.html           usda-loans.html        conventional-loans.html
jumbo-loans.html        renovation-loans.html   bank-statement-loans.html
dscr-loans.html         non-qm.html             construction-loans.html
investment-property-loans.html                  buy-before-you-sell.html
mortgage-advisor-sacramento.html    mortgage-advisor-roseville.html
mortgage-advisor-elk-grove.html     mortgage-advisor-folsom.html
mortgage-advisor-woodland.html      mortgage-advisor-davis.html
sitemap.xml             robots.txt              og-image.png
assets/styles.css       assets/scripts.js       assets/reviews.js
assets/dpa-data.js      assets/dpa-finder.js
```

DO NOT upload (build tooling only — not part of the live site):
```
build-pages.ps1     serve.ps1     partials-header.html     partials-footer.html
og-image-template.svg     DEPLOY-CHECKLIST.md     src/   (the whole folder)
```

> Tip: set the server's default document to `index.html` so championsofloans.com/ loads the homepage.

---

## 2. Before you publish — fill in these placeholders

- [ ] **Trustindex reviews widget** — create a free account at https://www.trustindex.io/,
      connect the "PRMG Mortgage - #ChampionsofLoans" Google listing, copy the widget ID,
      and replace `PASTE_TRUSTINDEX_WIDGET_ID_HERE` in:
        - `index.html`
        - `src/reviews.main.html`  → then re-run `build-pages.ps1` to regenerate `reviews.html`
      (Until done, the page shows the 5.0 / 97 badge + sample cards — still looks complete.)
- [ ] **Calendly link** — confirm `https://calendly.com/kenjrloans` is correct (used in all CTAs).
- [ ] **Formspree endpoints** — DPA Finder posts to `xykooqyv`, newsletter to `xaqkwaaz`.
      Log in to Formspree and confirm both forms route to the right inbox.
- [ ] **Apply / Contact links** — these go to PRMG's real systems (apply.prmgapp.com &
      tpoapps.prmg.net) per officer; spot-check one Apply Now and one Contact (✉) button.

---

## 3. Editing the site later (how the build works)

- Shared look/behavior: `assets/styles.css`, `assets/scripts.js` (edit once, affects all pages).
- Header/nav + footer (incl. legal): `partials-header.html` / `partials-footer.html`.
- Page content: `src/<page>.main.html`. Page titles/descriptions: the `$PAGES` table in `build-pages.ps1`.
- After ANY change to a `src/*.main.html`, a partial, or `build-pages.ps1`, run:
  ```
  powershell -ExecutionPolicy Bypass -File build-pages.ps1
  ```
  Then upload the regenerated `.html` files (and changed assets).
- `index.html`, `meet-the-team.html`, `first-time-buyer.html` are standalone — edit them directly.
- Preview locally any time: `powershell -ExecutionPolicy Bypass -File serve.ps1`
  then open http://localhost:8000/

---

## 4. DNS / hosting

- [ ] Point championsofloans.com (A / CNAME) to your host.
- [ ] Force HTTPS (SSL certificate) — required; the site uses https everywhere.
- [ ] Redirect www → root (or root → www), pick ONE and stay consistent with the canonical
      tags (they use the bare `https://championsofloans.com/`).
- [ ] Confirm 404s return a real 404 (optional: add a 404.html later).

---

## 5. Google Search Console  (do this day 1)

- [ ] Go to https://search.google.com/search-console and add property `championsofloans.com`.
- [ ] Verify (DNS TXT record is easiest, or upload the HTML verification file).
- [ ] Submit the sitemap:  `https://championsofloans.com/sitemap.xml`
- [ ] Use "URL Inspection" on the homepage → Request Indexing.
- [ ] Run a few key pages through the Rich Results Test:
      https://search.google.com/test/rich-results
      Check: homepage (LocalBusiness + FAQ), faq.html (FAQ), a city page (Service/area-served),
      a loan page (Service), contact.html (LocalBusiness w/ address).

## 5b. Bing Webmaster Tools
- [ ] https://www.bing.com/webmasters — add site, verify, submit the same sitemap
      (Bing powers ChatGPT/Copilot search too).

---

## 6. Google Business Profile — the #1 local/geo ranking lever

- [ ] Claim/manage "PRMG Mortgage - #ChampionsofLoans" (1545 River Park Drive, Ste 400).
- [ ] Make NAP EXACTLY match the site:
        Name:  PRMG Mortgage - #ChampionsofLoans  (or your exact registered listing name)
        Addr:  1545 River Park Drive, Suite 400, Sacramento, CA 95815
        Phone: (916) 732-2340
- [ ] Add the website URL: https://championsofloans.com/
- [ ] Primary category: Mortgage Lender. Secondary: Mortgage Broker, Loan Agency.
- [ ] Add services (FHA, VA, USDA, Conventional, Jumbo, Refinance, DPA, Non-QM, etc.),
      service areas (Sacramento, Roseville, Elk Grove, Folsom, Woodland, Davis), hours, photos.
- [ ] Keep requesting reviews (you're at 5.0 / 97). Respond to every review.
- [ ] Post updates (Google Posts) monthly — counts toward freshness.

---

## 7. Citations & backlinks (NAP consistency)

Make sure the SAME name/address/phone appears on:
- [ ] PRMG corporate store page & loan-officer profile (prmg.net)
- [ ] Zillow, BBB, Yelp, Birdeye, Experience.com, FastExpert
- [ ] Local Sacramento directories / chamber of commerce
- [ ] Realtor partner sites (link back to relevant pages, e.g., first-time-buyer / dpa-finder)

---

## 8. Analytics & tracking (already in the code)

- [ ] Google Analytics 4 is live (G-WR3RYEFCLH) — confirm real-time hits after launch.
- [ ] Crisp live chat is live (ID 79e88c62-...) — confirm it loads & routes to you.
- [ ] Cookie consent banner shows on first visit (CCPA/Consent Mode wired).
- [ ] In GA4, mark conversions: `generate_lead` (DPA form) and `apply_now_click` (Apply buttons).

---

## 9. Post-launch QA (click-test on phone + desktop)

- [ ] Every nav link + Loan Options dropdown resolves (no 404s).
- [ ] All 9 calculators compute; DPA Finder submits & shows success.
- [ ] Apply Now / Contact (✉) popups open for each loan officer.
- [ ] Tap-to-call and email links work on mobile.
- [ ] Logos match (brand bar + hero = branch logo); gold award banner displays.
- [ ] Reviews widget loads (after Trustindex ID added).
- [ ] Share the homepage link in a text/Slack to confirm the OG image preview shows.
- [ ] Run PageSpeed Insights: https://pagespeed.web.dev/ (aim for green on mobile).

---

## 10. Quick reference — IDs & endpoints

| Item | Value |
|---|---|
| GA4 | G-WR3RYEFCLH |
| Crisp Website ID | 79e88c62-ed7e-4411-8f5f-cc7ba6dd20fb |
| DPA Finder Formspree | https://formspree.io/f/xykooqyv |
| Newsletter Formspree | https://formspree.io/f/xaqkwaaz |
| Calendly | https://calendly.com/kenjrloans |
| Branch GBP (reviews) | search: PRMG Mortgage - #ChampionsofLoans |
| Canonical domain | https://championsofloans.com/ |

Licensed in 49 states (everywhere except New York). Equal Housing Opportunity Lender.
