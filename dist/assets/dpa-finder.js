/* =========================================================
   DPA Finder logic for the #ChampionsofLoans Team
   - Multi-step questionnaire engine (scoped to [data-dpa-q])
   - Lead-gate modal
   - In-house DPA database search (uses assets/dpa-data.js)
   ========================================================= */
(function(){
  function ready(fn){ if(document.readyState!=='loading'){fn();} else {document.addEventListener('DOMContentLoaded',fn);} }

  /* ---- helpers ---- */
  function flashWarn(step,msg){
    var w=step.querySelector('.q-warn');
    if(!w){ w=document.createElement('div'); w.className='q-warn alert-info'; w.style.borderLeftColor='#d63b3b'; w.style.marginTop='10px'; step.appendChild(w); }
    w.textContent=msg; setTimeout(function(){ if(w) w.remove(); },4000);
  }

  /* ---- Multi-step questionnaire engine ---- */
  function initQuestionnaire(form){
    var steps=form.querySelectorAll('.q-step');
    var segments=form.querySelectorAll('.q-progress .seg');
    var successEl=form.querySelector('.q-success');
    var current=0;
    function show(i,scroll){
      steps.forEach(function(s,idx){ s.classList.toggle('active',idx===i); });
      segments.forEach(function(seg,idx){ seg.classList.toggle('active',idx===i); seg.classList.toggle('done',idx<i); });
      current=i; if(scroll!==false) form.scrollIntoView({behavior:'smooth',block:'start'});
    }
    form.addEventListener('click',function(e){
      var next=e.target.closest('[data-next]'), back=e.target.closest('[data-back]'), submit=e.target.closest('[data-submit]');
      if(next){ e.preventDefault();
        var step=steps[current];
        var radios=step.querySelectorAll('input[type=radio]');
        if(radios.length && !step.querySelector('input[type=radio]:checked')){ flashWarn(step,'Please choose an option to continue.'); return; }
        var req=step.querySelectorAll('input[required],select[required]'); var ok=true;
        req.forEach(function(i){ if(!i.value.trim()) ok=false; });
        if(!ok){ flashWarn(step,'Please fill in all required fields.'); return; }
        if(current<steps.length-1) show(current+1,true);
      }
      if(back){ e.preventDefault(); if(current>0) show(current-1,true); }
      if(submit){ e.preventDefault();
        var step=steps[current];
        var req=step.querySelectorAll('input[required],select[required]'); var ok=true;
        req.forEach(function(i){ if(!i.value.trim()) ok=false; });
        if(!ok){ flashWarn(step,'Please fill in all required fields.'); return; }
        var ENDPOINTS={ 'dpa-q':{id:'xykooqyv',label:'DPA Finder Questionnaire'}, 'dpa-area-lead':{id:'xykooqyv',label:'DPA Area Match Request'} };
        var cfg=ENDPOINTS[form.id];
        var btn=submit, orig=btn.textContent;
        if(cfg){
          btn.disabled=true; btn.textContent='Sending...';
          var fd=new FormData(); fd.append('source',cfg.label); fd.append('advisor','#ChampionsofLoans Team - PRMG Sacramento');
          form.querySelectorAll('input[type=radio]:checked, select, input[type=text], input[type=email], input[type=tel]').forEach(function(el){ if(el.name && el.value) fd.append(el.name,el.value); });
          fetch('https://formspree.io/f/'+cfg.id,{method:'POST',headers:{'Accept':'application/json'},body:fd})
            .catch(function(){return{};})
            .then(function(){
              form.querySelector('.q-form-area').style.display='none';
              if(successEl){ successEl.style.display='block'; successEl.scrollIntoView({behavior:'smooth'}); }
              btn.textContent=orig; btn.disabled=false;
              try{ if(window.gtag) gtag('event','generate_lead',{form:form.id}); }catch(e){}
            });
        } else {
          form.querySelector('.q-form-area').style.display='none';
          if(successEl){ successEl.style.display='block'; successEl.scrollIntoView({behavior:'smooth'}); }
        }
      }
    });
    // highlight selected radio
    form.querySelectorAll('.q-options').forEach(function(group){
      group.addEventListener('change',function(){
        group.querySelectorAll('label').forEach(function(l){ l.classList.remove('selected'); });
        var c=group.querySelector('input:checked'); if(c) c.closest('label').classList.add('selected');
      });
    });
  }

  /* ---- Lead-gate modal ---- */
  function initLeadGate(){
    if(!document.getElementById('lead-gate-modal')){
      var modal=document.createElement('div');
      modal.id='lead-gate-modal'; modal.className='modal-shell';
      modal.innerHTML=''
        +'<div class="modal-card">'
        +'<button class="close-x" data-modal-close aria-label="Close">&times;</button>'
        +'<span class="kbd-pill" id="lg-context-pill">Personalized Match</span>'
        +'<h3 id="lg-title" style="margin:10px 0 6px;">Almost there. Where should we send your personalized results?</h3>'
        +'<p id="lg-sub" style="color:var(--ink-soft);font-size:.9rem;">A licensed advisor reviews each request. We never share your info, never spam you, and never run your credit without permission.</p>'
        +'<div style="margin-top:14px;text-align:left;">'
        +'<div class="calc-input-group"><label>Full Name</label><input type="text" id="lg-name" placeholder="First Last" required /></div>'
        +'<div class="calc-input-group"><label>Email</label><input type="email" id="lg-email" placeholder="you@example.com" required /></div>'
        +'<div class="calc-input-group"><label>Mobile Phone</label><input type="tel" id="lg-phone" placeholder="(916) 555-0123" required /></div>'
        +'</div>'
        +'<button class="btn btn-primary btn-lg btn-block" id="lg-submit" style="margin-top:8px;">Show My Personalized Results</button>'
        +'<p style="font-size:.72rem;margin-top:10px;color:var(--ink-soft);">By submitting, you agree to be contacted by the #ChampionsofLoans Team of PRMG. This is not a commitment to lend.</p>'
        +'</div>';
      document.body.appendChild(modal);
      modal.addEventListener('click',function(e){ if(e.target===modal || e.target.matches('[data-modal-close]')) close(); });
      document.getElementById('lg-submit').addEventListener('click', submit);
    }
    var modal=document.getElementById('lead-gate-modal');
    function open(context,endpoint){ var pill=document.getElementById('lg-context-pill'); if(pill&&context) pill.textContent=context; modal.dataset.endpoint=endpoint||'xzdooqjb'; modal.dataset.contextLabel=context||'Site Lead Gate'; modal.classList.add('open'); }
    function close(){ modal.classList.remove('open'); }
    function submit(){
      var name=document.getElementById('lg-name').value.trim(), email=document.getElementById('lg-email').value.trim(), phone=document.getElementById('lg-phone').value.trim();
      if(!name||!email||!phone){ alert('Please complete all three fields so we can send your personalized results.'); return; }
      sessionStorage.setItem('lg_submitted','1'); sessionStorage.setItem('lg_name',name); sessionStorage.setItem('lg_email',email); sessionStorage.setItem('lg_phone',phone);
      var endpoint=modal.dataset.endpoint||'xzdooqjb', contextLabel=modal.dataset.contextLabel||'Site Lead Gate';
      fetch('https://formspree.io/f/'+endpoint,{method:'POST',headers:{'Accept':'application/json','Content-Type':'application/json'},
        body:JSON.stringify({name:name,email:email,phone:phone,source:contextLabel,advisor:'#ChampionsofLoans Team - PRMG Sacramento'})}).catch(function(){});
      close();
      document.dispatchEvent(new CustomEvent('lead-gate:submitted',{detail:{name:name,email:email,phone:phone,context:contextLabel}}));
    }
    window.LeadGate={open:open,close:close};
  }

  /* ---- DPA database search ---- */
  function initDpaSearch(){
    var btn=document.getElementById('dpa-search-btn');
    var stateEl=document.getElementById('dpa-search-state');
    var areaEl=document.getElementById('dpa-search-area');
    var resultsE=document.getElementById('dpa-results');
    var metaE=document.getElementById('dpa-meta');
    if(!btn||!resultsE) return;
    if(!window.DPA_PROGRAMS||!window.DPA_PROGRAMS.length){
      resultsE.innerHTML='<div class="dpa-empty" style="color:#b94a48;"><strong>Database temporarily unavailable.</strong> Please refresh. If it persists, call the branch at <a href="tel:9167322340" style="color:inherit;text-decoration:underline;">(916) 732-2340</a> for a personalized DPA match.</div>';
      return;
    }
    var STATE_NAMES={AL:"Alabama",AK:"Alaska",AZ:"Arizona",AR:"Arkansas",CA:"California",CO:"Colorado",CT:"Connecticut",DE:"Delaware",DC:"District of Columbia",FL:"Florida",GA:"Georgia",HI:"Hawaii",ID:"Idaho",IL:"Illinois",IN:"Indiana",IA:"Iowa",KS:"Kansas",KY:"Kentucky",LA:"Louisiana",ME:"Maine",MD:"Maryland",MA:"Massachusetts",MI:"Michigan",MN:"Minnesota",MS:"Mississippi",MO:"Missouri",MT:"Montana",NE:"Nebraska",NV:"Nevada",NH:"New Hampshire",NJ:"New Jersey",NM:"New Mexico",NC:"North Carolina",ND:"North Dakota",OH:"Ohio",OK:"Oklahoma",OR:"Oregon",PA:"Pennsylvania",RI:"Rhode Island",SC:"South Carolina",SD:"South Dakota",TN:"Tennessee",TX:"Texas",UT:"Utah",VT:"Vermont",VA:"Virginia",WA:"Washington",WV:"West Virginia",WI:"Wisconsin",WY:"Wyoming",US:"National"};
    function esc(s){ return (s||'').replace(/[&<>"']/g,function(ch){return {"&":"&amp;","<":"&lt;",">":"&gt;","\"":"&quot;","'":"&#39;"}[ch];}); }
    function render(matches,stateCode,areaQuery){
      if(!matches.length){ resultsE.innerHTML='<div class="dpa-empty">No programs matched. Try removing the city/county filter or pick a neighboring state. Want a personalized list? <a href="#dpa-area-lead">Send your info below</a>.</div>'; if(metaE) metaE.textContent=''; return; }
      resultsE.innerHTML=matches.map(function(p){ return ''
        +'<div class="dpa-card"><div class="dpa-head"><span class="dpa-cat">'+esc(p.cat)+'</span><span class="dpa-state">'+esc(STATE_NAMES[p.state]||p.state)+'</span></div>'
        +'<h3>'+esc(p.name)+'</h3><div class="dpa-amount">'+esc(p.amount)+'</div>'
        +'<p><strong>'+esc(p.area)+'</strong> &middot; '+esc(p.synopsis||'')+'</p></div>';
      }).join('');
      if(metaE){ var where=stateCode?(STATE_NAMES[stateCode]||stateCode):'all states'; var areaLabel=areaQuery?(' matching "'+esc(areaQuery)+'"'):''; metaE.innerHTML='Showing <strong>'+matches.length+'</strong> program'+(matches.length===1?'':'s')+' in <strong>'+esc(where)+'</strong>'+areaLabel+'. Eligibility, funding, and overlays change frequently - we will confirm what is fundable for your scenario before any commitment.'; }
    }
    function executeSearch(){
      var stateCode=(stateEl.value||'').trim();
      var areaQuery=(areaEl.value||'').trim().toLowerCase();
      var all=window.DPA_PROGRAMS||[]; var matches=all;
      if(stateCode){
        var stateFullName=(STATE_NAMES[stateCode]||'').toLowerCase();
        matches=matches.filter(function(p){
          if(p.state===stateCode) return true;
          if(p.state==='US'){
            var area=(p.area||'').toLowerCase(); var m=area.match(/except\s+([a-z, ]+)/);
            if(m){ var ex=m[1].split(/[,\s]+/).filter(Boolean); if(ex.indexOf(stateCode.toLowerCase())>=0) return false; if(stateFullName && ex.some(function(e){return stateFullName.indexOf(e)>=0||e.indexOf(stateFullName)>=0;})) return false; }
            return true;
          }
          return false;
        });
      }
      if(areaQuery){
        matches=matches.filter(function(p){
          var area=(p.area||'').toLowerCase(), name=(p.name||'').toLowerCase();
          if(area.indexOf(areaQuery)>=0||name.indexOf(areaQuery)>=0) return true;
          if(area==='statewide'||area.indexOf('all counties')>=0||area.indexOf('all states')>=0||area.indexOf('nationwide')>=0) return true;
          if(p.state==='US') return true;
          return false;
        });
      }
      matches.sort(function(a,b){
        if(areaQuery){ var ah=(a.area||'').toLowerCase().indexOf(areaQuery)>=0?0:1, bh=(b.area||'').toLowerCase().indexOf(areaQuery)>=0?0:1; if(ah!==bh) return ah-bh; }
        return (a.state||'').localeCompare(b.state||'')||(a.area||'').localeCompare(b.area||'');
      });
      render(matches,stateCode,areaQuery);
      var top=resultsE.getBoundingClientRect().top+window.scrollY-90; window.scrollTo({top:top,behavior:'smooth'});
    }
    var pendingSearch=false;
    btn.addEventListener('click',function(e){ e.preventDefault();
      if(sessionStorage.getItem('lg_submitted')){ executeSearch(); return; }
      pendingSearch=true;
      if(window.LeadGate&&window.LeadGate.open){ window.LeadGate.open('DPA Database Search'); } else { executeSearch(); }
    });
    document.addEventListener('lead-gate:submitted',function(){ if(pendingSearch){ pendingSearch=false; executeSearch(); } });
    if(areaEl){ areaEl.addEventListener('keydown',function(e){ if(e.key==='Enter'){ e.preventDefault(); btn.click(); } }); }
  }

  ready(function(){
    document.querySelectorAll('[data-dpa-q]').forEach(initQuestionnaire);
    initLeadGate();
    initDpaSearch();
  });
})();
