/* =========================================================
   Live Google Reviews widget (Trustindex) for the
   #ChampionsofLoans Team - shows ALL branch Google reviews.
   ---------------------------------------------------------
   HOW TO ACTIVATE (one step, free, no code):
   1. Go to https://www.trustindex.io/  ->  create a free account.
   2. Connect your Google listing: "PRMG Mortgage - #ChampionsofLoans"
      (1545 River Park Drive, Sacramento). Choose a widget style.
   3. Trustindex gives you a loader URL like:
        https://cdn.trustindex.io/loader.js?abc123de-456...
      Copy ONLY the ID part after "loader.js?"  (e.g. abc123de-456...).
   4. Paste that ID into the widget element on the page(s):
        <div id="google-reviews-widget" data-trustindex-id="abc123de-456..."></div>
      It's already on reviews.html and index.html - just replace the
      PASTE_TRUSTINDEX_WIDGET_ID_HERE placeholder.

   Once set, this script loads the Trustindex widget (which displays all
   your Google reviews, auto-updating) and hides the static fallback cards.
   If no ID is set, the static cards + 5.0/97 badge stay in place.
   ========================================================= */
(function () {
  var el = document.getElementById('google-reviews-widget');
  if (!el) return;
  var id = (el.getAttribute('data-trustindex-id') || '').trim();
  if (!id || /PASTE_/i.test(id) || /YOUR_/i.test(id)) return; // not configured -> keep static fallback

  // Hide the static fallback rail that immediately follows the widget
  var fb = el.nextElementSibling;
  if (fb && fb.classList && fb.classList.contains('reviews-rail')) fb.style.display = 'none';

  // Inject the Trustindex loader at the widget location
  var s = document.createElement('script');
  s.defer = true; s.async = true;
  s.src = 'https://cdn.trustindex.io/loader.js?' + encodeURIComponent(id);
  el.appendChild(s);
})();
