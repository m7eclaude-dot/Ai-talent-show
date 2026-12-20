(function(){
var d=document.documentElement;
d.classList.add('js');
var R=matchMedia&&matchMedia('(prefers-reduced-motion:reduce)').matches;

// Binary rain background
var cv=document.getElementById('bg');
if(cv&&cv.getContext){
  var x=cv.getContext('2d'),S=26,C=[],F='13px ui-monospace,monospace';
  var init=function(){
    cv.width=innerWidth;cv.height=innerHeight;C=[];x.font=F;x.textBaseline='top';
    for(var px=S;px<cv.width;px+=S)C.push({x:px,y:Math.random()*-cv.height,s:2+Math.random()*6});
    if(R){
      x.fillStyle='rgba(140,231,209,.07)';
      C.forEach(function(c){for(var y=0;y<cv.height;y+=S)x.fillText(Math.random()<.5?'0':'1',c.x,y)});
      return;
    }
    step();
  };
  var step=function(){
    x.fillStyle='#0b111029';x.fillRect(0,0,cv.width,cv.height);
    C.forEach(function(c){
      var ch=Math.random()<.5?'0':'1';
      x.fillStyle='#8ce7d1cc';x.fillText(ch,c.x,c.y);
      x.fillStyle='#c7fa6347';x.fillText(ch,c.x,c.y-S);
      x.fillText(ch,c.x,c.y-S*2);
      c.y+=c.s;if(c.y>cv.height+S*2){c.y=-Math.random()*200;c.s=2+Math.random()*6}
    });
  };
  if(!R){var t0=0,loop=function(t){if(t-t0>50){t0=t;step()}requestAnimationFrame(loop)};requestAnimationFrame(loop)}
  init();
  var rt;addEventListener('resize',function(){clearTimeout(rt);rt=setTimeout(init,150)});
}

// Reveal on scroll
var rv=[].slice.call(document.querySelectorAll('.sh,.ft,.ph,.rub,.jg,.rl,.ic,.dt,.faq,.cta,.co,.ts,.tools,.flags,.fig'));
rv.forEach(function(e){e.setAttribute('data-reveal','');e.style.setProperty('--rd',Math.min([].indexOf.call(e.parentNode.children,e),4)*70+'ms')});
if(R||!window.IntersectionObserver)rv.forEach(function(e){e.classList.add('iv')});
else{
  var o=new IntersectionObserver(function(es){es.forEach(function(e){if(e.isIntersecting){e.target.classList.add('iv');o.unobserve(e.target)}})},{threshold:.12,rootMargin:'0px 0px -8% 0px'});
  rv.forEach(function(e){o.observe(e)});
}

// Mobile nav
var mt=document.querySelector('.mt'),nv=document.getElementById('site-nav');
if(mt&&nv){
  var set=function(o){mt.setAttribute('aria-expanded',String(o));nv.classList.toggle('open',o)};
  mt.addEventListener('click',function(){set(mt.getAttribute('aria-expanded')!=='true')});
  nv.addEventListener('click',function(e){if(e.target.closest('a'))set(false)});
  document.addEventListener('keydown',function(e){if(e.key==='Escape'&&nv.classList.contains('open')){set(false);mt.focus()}});
  addEventListener('resize',function(){if(innerWidth>680&&nv.classList.contains('open'))set(false)});
}

// Copy buttons
[].forEach.call(document.querySelectorAll('[data-copy]'),function(b){
  b.addEventListener('click',function(){
    var t=document.getElementById(b.getAttribute('data-copy')),v=t.textContent.trim(),old=b.textContent;
    var sel=function(){var r=document.createRange();r.selectNodeContents(t);var g=getSelection();g.removeAllRanges();g.addRange(r);b.textContent='Selected';setTimeout(function(){b.textContent=old},1800)};
    var done=function(){b.textContent='Copied';b.setAttribute('aria-label','Command copied to clipboard');setTimeout(function(){b.textContent=old},1600)};
    if(navigator.clipboard&&navigator.clipboard.writeText)navigator.clipboard.writeText(v).then(done,sel);else sel();
  });
});
})();
