/* =========================================================
   #ChampionsofLoans Team Powered By PRMG Mortgage - shared JS
   ========================================================= */

/* ============ Consent-gated tracking (CIPA / CCPA) ============
   GA4 and Microsoft Clarity load only after the visitor clicks
   "Accept". The LeadConnector chat widget loads after the visitor
   makes ANY consent choice (Accept or Decline) - and immediately
   for returning visitors who already chose - so the chat never
   overlays and blocks the consent banner on first load.
   ============================================================ */
window.COL_TRACKERS_LOADED=false;
window.COL_loadTrackers=function(){
  if(window.COL_TRACKERS_LOADED)return; window.COL_TRACKERS_LOADED=true;
  /* Google Analytics 4 */
  try{
    window.dataLayer=window.dataLayer||[];
    window.gtag=window.gtag||function(){dataLayer.push(arguments);};
    var ga=document.createElement('script');ga.async=true;
    ga.src='https://www.googletagmanager.com/gtag/js?id=G-WR3RYEFCLH';
    document.head.appendChild(ga);
    gtag('js',new Date());
    gtag('config','G-WR3RYEFCLH',{anonymize_ip:true});
  }catch(e){}
  /* Microsoft Clarity */
  try{
    (function(c,l,a,r,i,t,y){c[a]=c[a]||function(){(c[a].q=c[a].q||[]).push(arguments)};t=l.createElement(r);t.async=1;t.src='https://www.clarity.ms/tag/'+i;y=l.getElementsByTagName(r)[0];y.parentNode.insertBefore(t,y);})(window,document,'clarity','script','x6x6ms7kdb');
  }catch(e){}
};
window.COL_CHAT_LOADED=false;
window.COL_loadChat=function(){
  if(window.COL_CHAT_LOADED)return; window.COL_CHAT_LOADED=true;
  try{
    var cw=document.createElement('chat-widget');
    cw.setAttribute('location-id','1ge3bWACNVbawJ5kMqmu');
    cw.setAttribute('prompt-msg','Hi there! Have a question? Chat with us here.');
    cw.setAttribute('agency-name','Loan Officer CRM');
    cw.setAttribute('agency-website','https://loanofficercrm.ai/');
    cw.setAttribute('chat-type','allInOneChat');
    cw.setAttribute('show-consent-checkbox','true');
    cw.setAttribute('source','WEB_USER');
    document.body.appendChild(cw);
    var ls=document.createElement('script');ls.src='https://widgets.leadconnectorhq.com/loader.js';
    ls.setAttribute('data-resources-url','https://widgets.leadconnectorhq.com/chat-widget/loader.js');
    document.body.appendChild(ls);
  }catch(e){}
};

/* ============ helpers ============ */
function num(v){v=(v+'').replace(/[^0-9.\-]/g,'');return parseFloat(v)||0;}
function dollars(v){return '$'+Math.max(0,Math.round(v)).toLocaleString();}
function setText(id,val){var e=document.getElementById(id);if(e)e.textContent=val;}
function g(id){var e=document.getElementById(id);return e?e.value:'';}

/* Apply Now with optional analytics ping */
function leadApply(url,officer){
  try{ if(window.gtag) gtag('event','apply_now_click',{loan_officer:officer}); }catch(e){}
  window.open(url,'_blank');
}

/* PRMG Property Tax Rate Table (subset) */
var PRMG_TAX_RATES={AZ:0.0085,CA:0.0125,FL:0.0150,GA:0.0100,NJ:0.0200,NV:0.0100,OR:0.0100,TX:0.0175,WA:0.0125};

document.addEventListener('DOMContentLoaded', function () {
  /* ---- Mobile menu ---- */
  var toggle=document.querySelector('.menu-toggle'),nav=document.querySelector('.nav-main');
  if(toggle&&nav){
    toggle.addEventListener('click',function(){
      var open=nav.classList.toggle('open');
      toggle.setAttribute('aria-expanded',open?'true':'false');
      toggle.innerHTML=open?'✕':'☰';
    });
    nav.querySelectorAll('a').forEach(function(a){a.addEventListener('click',function(){nav.classList.remove('open');toggle.innerHTML='☰';});});
  }

  /* ---- Highlight active nav link ---- */
  try{
    var here=(location.pathname.split('/').pop()||'index.html').toLowerCase();
    document.querySelectorAll('.nav-main > a').forEach(function(a){
      var href=(a.getAttribute('href')||'').split('/').pop().toLowerCase();
      if(href===here || (here===''&&href==='index.html') || (here==='index.html'&&href==='/')) a.classList.add('active');
    });
  }catch(e){}

  /* ---- Loan Options dropdown ---- */
  document.querySelectorAll('.has-sub').forEach(function(sub){
    var trig=sub.querySelector('.has-sub-trigger');if(!trig)return;
    trig.addEventListener('click',function(e){e.preventDefault();e.stopPropagation();
      var open=sub.classList.toggle('open');trig.setAttribute('aria-expanded',open?'true':'false');});
  });
  document.addEventListener('click',function(e){
    document.querySelectorAll('.has-sub.open').forEach(function(sub){if(!sub.contains(e.target))sub.classList.remove('open');});
  });

  /* ---- Calculator tab switching ---- */
  document.querySelectorAll('.calc-tab').forEach(function(tab){
    tab.addEventListener('click',function(){
      var key=this.getAttribute('data-calc');
      document.querySelectorAll('.calc-tab').forEach(function(t){t.classList.remove('active');});
      document.querySelectorAll('.calc-panel').forEach(function(p){p.classList.remove('active');});
      this.classList.add('active');
      var panel=document.querySelector('.calc-panel[data-panel="'+key+'"]');
      if(panel)panel.classList.add('active');
    });
  });

  /* ---- Calculators ---- */
  if(document.getElementById('pmt-calc')) initPaymentCalc();
  if(document.getElementById('aff-calc')) initAffordabilityCalc();
  if(document.getElementById('bp-calc'))  initBuyingPowerCalc();
  if(document.getElementById('refi-calc'))initRefiCalc();
  if(document.getElementById('rvb-calc')) initRentVsBuy();
  if(document.getElementById('bnw-calc')) initBuyNowVsWait();
  if(document.getElementById('va-calc'))  initVaCalc();
  if(document.getElementById('dscr-calc'))initDscrCalc();
  if(document.getElementById('snp-calc')) initSellerCalc();

  /* ---- DPA questionnaire ---- */
  document.querySelectorAll('[data-questionnaire]').forEach(initQuestionnaire);

  /* ---- Contact modal ---- */
  var overlay=document.getElementById('lo-overlay'),iframe=document.getElementById('lo-iframe'),closeBtn=document.getElementById('lo-close');
  if(overlay&&iframe){
    document.querySelectorAll('.lo-contact').forEach(function(btn){
      btn.addEventListener('click',function(){iframe.src=this.getAttribute('data-iframe-src');overlay.classList.add('open');});
    });
    function closePopup(){overlay.classList.remove('open');iframe.src='';}
    if(closeBtn)closeBtn.addEventListener('click',closePopup);
    overlay.addEventListener('click',function(e){if(e.target===overlay)closePopup();});
    document.addEventListener('keydown',function(e){if(e.key==='Escape')closePopup();});
  }

  /* ---- Cookie consent (CIPA-compliant gating) ---- */
  try{
    var consent=localStorage.getItem('clr_cookie_consent');var banner=document.getElementById('cookie-consent-banner');
    if(consent==='accepted'){ window.COL_loadTrackers(); window.COL_loadChat(); }
    else if(consent==='declined'){ window.COL_loadChat(); }
    else { if(banner)banner.style.display='block'; }
    var acc=document.getElementById('cookie-accept'),dec=document.getElementById('cookie-decline');
    if(acc)acc.addEventListener('click',function(){localStorage.setItem('clr_cookie_consent','accepted');if(banner)banner.style.display='none';window.COL_loadTrackers();window.COL_loadChat();});
    if(dec)dec.addEventListener('click',function(){localStorage.setItem('clr_cookie_consent','declined');if(banner)banner.style.display='none';window.COL_loadChat();});
  }catch(e){}
});

/* ============ Payment ============ */
function initPaymentCalc(){
  var ids=['pmt-price','pmt-down','pmt-rate','pmt-term','pmt-tax','pmt-ins','pmt-hoa'];
  ids.forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var price=num(g('pmt-price')),down=num(g('pmt-down')),rate=num(g('pmt-rate'))/100,term=num(g('pmt-term')),
        tax=num(g('pmt-tax')),ins=num(g('pmt-ins')),hoa=num(g('pmt-hoa'));
    var loan=Math.max(0,price-down),r=rate/12,n=term*12;
    var pi=(loan*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1))||0;
    var pmi=(loan/price)>0.8&&price>0?loan*0.0055/12:0;
    var total=pi+tax/12+ins/12+hoa+pmi;
    setText('pmt-out-pi',dollars(pi));setText('pmt-out-tax',dollars(tax/12));setText('pmt-out-ins',dollars(ins/12));
    setText('pmt-out-hoa',dollars(hoa));setText('pmt-out-pmi',dollars(pmi));setText('pmt-out-total',dollars(total));setText('pmt-out-loan',dollars(loan));
  }
  recalc();
}
/* ============ Affordability ============ */
function initAffordabilityCalc(){
  ['aff-income','aff-debts','aff-down','aff-rate','aff-dti'].forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var income=num(g('aff-income')),debts=num(g('aff-debts')),down=num(g('aff-down')),rate=num(g('aff-rate'))/100,dti=num(g('aff-dti'))/100;
    var maxHousing=Math.max(0,income*dti-debts),r=rate/12,n=360,price=0;
    for(var p=50000;p<=3000000;p+=5000){
      var loan=Math.max(0,p-down),pi=(loan*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1))||0,ti=p*0.0145/12,
          pmi=(loan/p)>0.8?loan*0.0055/12:0;
      if(pi+ti+pmi>maxHousing){price=p-5000;break;}
    }
    setText('aff-out-price',dollars(price));setText('aff-out-payment',dollars(maxHousing));
  }
  recalc();
}
/* ============ Buying Power ============ */
function initBuyingPowerCalc(){
  ['bp-state','bp-income','bp-debts','bp-down','bp-rate','bp-term','bp-dti'].forEach(function(id){var el=document.getElementById(id);if(el){el.addEventListener('input',recalc);el.addEventListener('change',recalc);}});
  function recalc(){
    var income=num(g('bp-income'));if(!income)return;
    var debts=num(g('bp-debts')),down=num(g('bp-down')),rate=num(g('bp-rate'))/100,term=num(g('bp-term')),dti=num(g('bp-dti'))/100;
    var maxMonthly=Math.max(0,income*dti-debts);
    var st=g('bp-state')||'CA',taxRate=PRMG_TAX_RATES[st]||0.0125,insRate=0.0035;
    var lbl=document.getElementById('bp-tax-label');if(lbl)lbl.textContent='('+st+' ~'+(taxRate*100).toFixed(2)+'%)';
    var r=rate/12,n=term*12;
    function totalAt(p){var loan=Math.max(0,p-down),piti=r>0?(loan*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1)):0,
      tax=p*taxRate/12,ins=p*insRate/12,pmi=(loan/p)>0.8?loan*0.0055/12:0;return{piti:piti,tax:tax,ins:ins,pmi:pmi,total:piti+tax+ins+pmi,loan:loan};}
    var lo=50000,hi=5000000;for(var i=0;i<32;i++){var mid=(lo+hi)/2;if(totalAt(mid).total>maxMonthly)hi=mid;else lo=mid;}
    var price=Math.max(50000,Math.floor(lo/1000)*1000),o=totalAt(price);
    setText('bp-out-price',dollars(price));setText('bp-out-payment',dollars(o.total));setText('bp-out-pi',dollars(o.piti));
    setText('bp-out-tax',dollars(o.tax));setText('bp-out-ins',dollars(o.ins));setText('bp-out-pmi',dollars(o.pmi));setText('bp-out-loan',dollars(o.loan));
  }
  recalc();
}
/* ============ Refinance ============ */
function initRefiCalc(){
  ['refi-balance','refi-current-payment','refi-new-rate','refi-new-term','refi-costs'].forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var bal=num(g('refi-balance')),newRate=num(g('refi-new-rate'))/100,term=num(g('refi-new-term')),oldPay=num(g('refi-current-payment')),costs=num(g('refi-costs'));
    var r=newRate/12,n=term*12,newPay=(bal*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1))||0,sav=oldPay-newPay,be=sav>0?Math.ceil(costs/sav):0;
    setText('refi-out-newpay',dollars(newPay));setText('refi-out-savings',dollars(sav));setText('refi-out-annual',dollars(sav*12));
    setText('refi-out-breakeven',be>0?be+' months':'-');
  }
  recalc();
}

/* ============ Rent vs Buy ============ */
function initRentVsBuy(){
  ['rvb-rent','rvb-price','rvb-down','rvb-rate','rvb-years','rvb-appreciation'].forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var rent=num(g('rvb-rent')),price=num(g('rvb-price')),down=num(g('rvb-down')),rate=num(g('rvb-rate'))/100,years=num(g('rvb-years')),appr=num(g('rvb-appreciation'))/100;
    var loan=Math.max(0,price-down),r=rate/12,n=360,k=years*12;
    var pi=r>0?(loan*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1)):0;
    var tax=price*0.011/12,ins=price*0.0035/12,monthlyOwn=pi+tax+ins;
    var futureValue=price*Math.pow(1+appr,years);
    var remaining=r>0?loan*(Math.pow(1+r,n)-Math.pow(1+r,k))/(Math.pow(1+r,n)-1):Math.max(0,loan-(loan/n)*k);
    var equity=Math.max(0,futureValue-remaining);
    var totalOwnership=down+monthlyOwn*12*years;
    var netOwn=totalOwnership-equity;
    var totalRent=rent*12*years;
    setText('rvb-out-rent',dollars(totalRent));setText('rvb-out-own-cost',dollars(totalOwnership));
    setText('rvb-out-equity',dollars(equity));setText('rvb-out-net',dollars(netOwn));setText('rvb-out-savings',dollars(totalRent-netOwn));
  }
  recalc();
}
/* ============ Buy Now vs Wait ============ */
function initBuyNowVsWait(){
  ['bnw-price','bnw-rate-now','bnw-rate-future','bnw-appr','bnw-wait','bnw-down'].forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var price=num(g('bnw-price')),rateNow=num(g('bnw-rate-now'))/100,rateFut=num(g('bnw-rate-future'))/100,appr=num(g('bnw-appr'))/100,wait=num(g('bnw-wait')),down=num(g('bnw-down'));
    var r1=rateNow/12,r2=rateFut/12,n=360,k=wait*12;
    var loanNow=Math.max(0,price-down),piNow=r1>0?(loanNow*(r1*Math.pow(1+r1,n))/(Math.pow(1+r1,n)-1)):0;
    var futurePrice=price*Math.pow(1+appr,wait),loanFut=Math.max(0,futurePrice-down),piFut=r2>0?(loanFut*(r2*Math.pow(1+r2,n))/(Math.pow(1+r2,n)-1)):0;
    var appreciation=futurePrice-price;
    var remainingNow=r1>0?loanNow*(Math.pow(1+r1,n)-Math.pow(1+r1,k))/(Math.pow(1+r1,n)-1):Math.max(0,loanNow-(loanNow/n)*k);
    var principalPaid=Math.max(0,loanNow-remainingNow),equityGained=appreciation+principalPaid;
    setText('bnw-out-now-pay',dollars(piNow));setText('bnw-out-future-pay',dollars(piFut));setText('bnw-out-future-price',dollars(futurePrice));
    setText('bnw-out-equity',dollars(equityGained));setText('bnw-out-diff',dollars(piFut-piNow)+' / mo');
  }
  recalc();
}
/* ============ VA Loan Calculator ============ */
function initVaCalc(){
  ['va-price','va-down','va-rate','va-term','va-use','va-tax','va-ins','va-disability','va-roll'].forEach(function(id){var el=document.getElementById(id);if(el){el.addEventListener('input',recalc);el.addEventListener('change',recalc);}});
  function recalc(){
    var price=num(g('va-price')),down=num(g('va-down')),rate=num(g('va-rate'))/100,term=num(g('va-term')),use=g('va-use'),tax=num(g('va-tax')),ins=num(g('va-ins'));
    var disability=document.getElementById('va-disability')&&document.getElementById('va-disability').checked;
    var roll=document.getElementById('va-roll')&&document.getElementById('va-roll').checked;
    var baseLoan=Math.max(0,price-down),downPct=price>0?down/price:0,feePct=0;
    if(!disability){ if(downPct>=0.10)feePct=0.0125; else if(downPct>=0.05)feePct=0.0150; else feePct=(use==='subsequent')?0.0330:0.0215; }
    var fee=baseLoan*feePct,totalLoan=roll?baseLoan+fee:baseLoan,r=rate/12,n=term*12;
    var pi=r>0?(totalLoan*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1)):0,total=pi+tax/12+ins/12;
    setText('va-out-total',dollars(total));setText('va-out-loan',dollars(totalLoan));setText('va-out-fee',dollars(fee));
    setText('va-out-fee-pct',(feePct*100).toFixed(2)+'%');setText('va-out-pi',dollars(pi));setText('va-out-tax',dollars(tax/12));setText('va-out-ins',dollars(ins/12));
  }
  recalc();
}
/* ============ DSCR Calculator ============ */
function initDscrCalc(){
  ['dscr-rent','dscr-price','dscr-down','dscr-rate','dscr-term','dscr-tax','dscr-ins','dscr-hoa'].forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var rent=num(g('dscr-rent')),price=num(g('dscr-price')),down=num(g('dscr-down')),rate=num(g('dscr-rate'))/100,term=num(g('dscr-term')),tax=num(g('dscr-tax')),ins=num(g('dscr-ins')),hoa=num(g('dscr-hoa'));
    var loan=Math.max(0,price-down),r=rate/12,n=term*12,pi=r>0?(loan*(r*Math.pow(1+r,n))/(Math.pow(1+r,n)-1)):0;
    var piti=pi+tax/12+ins/12+hoa,dscr=piti>0?rent/piti:0,tier='';
    if(dscr>=1.25)tier='🟢 Strong (best pricing)'; else if(dscr>=1.0)tier='🟡 Standard (qualifies)'; else if(dscr>=0.75)tier='🟠 Sub-1.0 (some programs)'; else tier='🔴 Below program minimums';
    setText('dscr-out-pi',dollars(pi));setText('dscr-out-piti',dollars(piti));setText('dscr-out-rent',dollars(rent));setText('dscr-out-dscr',dscr.toFixed(2));setText('dscr-out-tier',tier);
  }
  recalc();
}
/* ============ Seller Net Proceeds ============ */
function initSellerCalc(){
  ['snp-price','snp-mortgage','snp-agent','snp-closing','snp-repairs','snp-other'].forEach(function(id){var el=document.getElementById(id);if(el)el.addEventListener('input',recalc);});
  function recalc(){
    var price=num(g('snp-price')),mortgage=num(g('snp-mortgage')),agentPct=num(g('snp-agent'))/100,closingPct=num(g('snp-closing'))/100,repairs=num(g('snp-repairs')),other=num(g('snp-other'));
    var agentFee=price*agentPct,closingCosts=price*closingPct,totalCosts=agentFee+closingCosts+repairs+other,net=price-mortgage-totalCosts;
    setText('snp-out-agent',dollars(agentFee));setText('snp-out-closing',dollars(closingCosts));setText('snp-out-totalcosts',dollars(totalCosts));setText('snp-out-net',dollars(net));
  }
  recalc();
}
/* ============ Questionnaire engine (DPA Finder) ============ */
function initQuestionnaire(form){
  var steps=form.querySelectorAll('.q-step'),current=0,successEl=form.querySelector('.q-success');
  function show(i,scroll){steps.forEach(function(s,idx){s.style.display=idx===i?'block':'none';});current=i;if(scroll)form.scrollIntoView({behavior:'smooth',block:'center'});}
  show(0,false);
  form.addEventListener('click',function(e){
    var next=e.target.closest('[data-next]'),back=e.target.closest('[data-back]'),submit=e.target.closest('[data-submit]');
    if(next){e.preventDefault();
      var req=steps[current].querySelectorAll('input[required],select[required]');var ok=true;req.forEach(function(i){if(!i.value.trim())ok=false;});
      if(!ok){alert('Please complete the fields to continue.');return;}
      if(current<steps.length-1)show(current+1,true);}
    if(back){e.preventDefault();if(current>0)show(current-1,true);}
    if(submit){e.preventDefault();
      var req=steps[current].querySelectorAll('input[required]');var ok=true;req.forEach(function(i){if(!i.value.trim())ok=false;});
      if(!ok){alert('Please fill in all required fields.');return;}
      var fd=new FormData();fd.append('source','Branch DPA Finder');fd.append('advisor','#ChampionsofLoans Team - PRMG Sacramento');
      form.querySelectorAll('input,select').forEach(function(el){if(el.name&&el.value)fd.append(el.name,el.value);});
      var btn=submit;btn.disabled=true;btn.textContent='Sending...';
      fetch('https://formspree.io/f/xykooqyv',{method:'POST',headers:{'Accept':'application/json'},body:fd})
        .catch(function(){return{};})
        .then(function(){
          form.querySelector('.q-form-area').style.display='none';
          if(successEl)successEl.style.display='block';
          try{if(window.gtag)gtag('event','generate_lead',{form:'dpa-finder'});}catch(e){}
        });
    }
  });
}
