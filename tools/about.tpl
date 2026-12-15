<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Альбом с твоими эмоциями: нарисуй, что чувствуешь</title>
<meta name="description" content="Бесплатный альбом для рисования чувств: живые краски, ведро под музыку, художники и котик. Работает в браузере, без регистрации.">
<meta property="og:type" content="website">
<meta property="og:locale" content="ru_RU">
<meta property="og:title" content="Альбом с твоими эмоциями">
<meta property="og:description" content="Выбери, что чувствуешь, и нарисуй это. Котик посидит рядом.">
<meta property="og:url" content="https://whiteegoldd.github.io/emotions-app/about/">
<meta property="og:image" content="https://whiteegoldd.github.io/emotions-app/about/img/og.jpg">
<meta name="twitter:card" content="summary_large_image">
<link rel="canonical" href="https://whiteegoldd.github.io/emotions-app/about/">
<link rel="icon" href="../icon.png">
<link rel="apple-touch-icon" href="../icon.png">
<meta name="theme-color" content="#080a1a">
<meta name="color-scheme" content="only dark">
<meta name="darkreader-lock">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Onest:wght@400;600;800&display=swap">
<style>
:root{--ink:#f4ebf1;--mute:#b9adc1;--acc:#e8a0c0;--acc-ink:#2b1423;--line:rgba(255,255,255,.16);--surf:rgba(32,26,48,.72);--paper:#f6efec;--c:#3FA796;--gh:clamp(150px,24vw,290px);color-scheme:dark}
*{box-sizing:border-box}
html{background:#080a1a;scroll-behavior:smooth}
body{margin:0;min-height:100vh;color:var(--ink);font:400 17px/1.6 Onest,system-ui,sans-serif;background:linear-gradient(180deg,#080a1a 0,#14122b 45%,#2a1832 82%,#4a2644 100%);overflow-x:hidden;overflow-x:clip;-webkit-text-size-adjust:100%}
#sky{position:absolute;inset:0;width:100%;height:100%;pointer-events:none}
.wrap{max-width:1180px;margin:0 auto;padding:0 clamp(18px,4vw,40px);position:relative}
h1,h2{margin:0;font-weight:800;letter-spacing:-.022em;text-wrap:balance}
h1{font-size:clamp(2.35rem,5vw,4rem);line-height:1.06}
h2{font-size:clamp(1.7rem,3.2vw,2.6rem);line-height:1.14}
p{margin:0;text-wrap:pretty}
.txt{color:var(--mute);max-width:34em}
h2+.txt{margin-top:14px}
a{color:var(--acc)}
:focus-visible{outline:3px solid var(--acc);outline-offset:4px;border-radius:8px}
.go{display:inline-flex;align-items:center;min-height:54px;padding:0 28px;border-radius:16px;background:var(--acc);color:var(--acc-ink);font-weight:800;font-size:1.06rem;text-decoration:none;transition:background .2s,transform .2s}
.go:hover{background:#f3b6d1;transform:translateY(-2px)}
.go:active{transform:none}

/* Первый экран */
.hero{display:grid;grid-template-columns:minmax(0,5fr) minmax(0,7fr);gap:clamp(28px,5vw,72px);align-items:center;padding-top:clamp(150px,21vh,210px);padding-bottom:clamp(60px,10vh,110px)}
.hero .txt{margin:20px 0 30px;font-size:1.1rem}
.free{display:block;margin-top:14px;color:var(--mute);font-size:.95rem}
.show{position:relative}
.show::before{content:"";position:absolute;inset:-12% -8%;background:radial-gradient(closest-side,var(--c),transparent);opacity:.3;transition:background .5s;pointer-events:none}
.canvas{position:relative;aspect-ratio:2/1;border-radius:4px;overflow:hidden;background:var(--paper);box-shadow:0 1px 0 rgba(255,255,255,.35) inset,0 24px 50px -14px rgba(0,0,0,.75)}
.canvas img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;opacity:0;transition:opacity .5s}
.canvas img.on{opacity:1}
.emos{position:relative;display:flex;flex-wrap:wrap;gap:8px;margin-top:20px}
.emos button{display:inline-flex;align-items:center;gap:9px;min-height:44px;padding:0 15px 0 12px;border-radius:13px;border:1px solid var(--line);background:var(--surf);color:var(--ink);font:600 .97rem Onest,system-ui,sans-serif;cursor:pointer;transition:background .2s,border-color .2s}
.emos i{width:15px;height:15px;border-radius:50%;background:var(--e);box-shadow:0 0 0 2px rgba(255,255,255,.2)}
.emos button:hover{border-color:var(--e)}
.emos button[aria-pressed=true]{border-color:var(--e);background:color-mix(in srgb,var(--e) 38%,#1c172b)}

/* Котик: тот же, что в альбоме */
.kitten{position:absolute;z-index:2;right:7%;bottom:100%;width:clamp(132px,15vw,190px);margin-bottom:calc(clamp(132px,15vw,190px)*-.168)}
.kitten button{display:block;width:100%;padding:0;border:0;background:none;cursor:pointer;-webkit-tap-highlight-color:transparent}
.kitten svg{display:block;width:100%;height:auto;overflow:visible}
.seat,.note{display:none}
.happy,.bubble{opacity:0;transition:opacity .25s}
.purring .happy{opacity:1}.purring .eye{opacity:0}
.say{position:absolute;right:88%;bottom:52%;width:max-content;max-width:min(270px,52vw);padding:10px 15px;border-radius:16px 16px 4px 16px;background:#fff6fb;color:#3a2438;font-weight:600;font-size:.97rem;line-height:1.35}

/* Разделы */
section{padding:clamp(56px,9vh,104px) 0;position:relative}
.two{display:grid;grid-template-columns:minmax(0,7fr) minmax(0,5fr);gap:clamp(28px,5vw,72px);align-items:center}
.two.flip{grid-template-columns:minmax(0,5fr) minmax(0,7fr)}
.two.flip .pic{order:2}
.pic img{display:block;width:100%;height:auto;border-radius:4px;box-shadow:0 24px 50px -14px rgba(0,0,0,.75)}
.txt+.txt{margin-top:12px}
#pad{display:block;width:100%;aspect-ratio:2/1;border-radius:4px;background:var(--paper);cursor:crosshair;touch-action:pan-y;box-shadow:0 24px 50px -14px rgba(0,0,0,.75)}
.tray{display:flex;flex-wrap:wrap;align-items:center;gap:6px;margin-top:14px}
.tray button.p{width:44px;height:44px;padding:0;border:0;background:none;cursor:pointer;display:grid;place-items:center}
.tray button.p::before{content:"";width:30px;height:30px;border-radius:50%;background:var(--e);box-shadow:0 0 0 2px rgba(255,255,255,.22);transition:box-shadow .15s}
.tray button.p[aria-pressed=true]::before{box-shadow:0 0 0 3px #1b1730,0 0 0 6px var(--ink)}
.tray .clr{margin-left:auto;min-height:44px;padding:0 12px;border:0;background:none;color:var(--acc);font:600 .97rem Onest,system-ui,sans-serif;cursor:pointer}

.pile{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));margin-top:clamp(30px,5vh,48px)}
.pile figure{margin:0 -3px;padding:8px 8px 10px;background:#fbf6f3;color:#3a2f3e;border-radius:4px;box-shadow:0 12px 24px -8px rgba(0,0,0,.65);rotate:var(--r);transition:translate .25s,rotate .25s}
.pile figure:hover{translate:0 -12px;rotate:0deg;z-index:2}
.pile img{display:block;width:100%;height:auto;aspect-ratio:2/3;object-fit:cover;object-position:var(--x,50%) 50%;border-radius:2px}
.pile figcaption{margin-top:8px;font-weight:600;font-size:.9rem;line-height:1.2;text-align:center}

.arts{margin:clamp(24px,4vh,40px) 0 0;border-top:1px solid var(--line)}
.arts div{display:grid;grid-template-columns:220px 1fr;gap:4px 24px;align-items:baseline;padding:15px 0;border-bottom:1px solid var(--line)}
.arts dt{display:flex;align-items:center;gap:12px;font-weight:800}
.arts dt i{width:15px;height:15px;border-radius:50%;background:var(--e);box-shadow:0 0 0 2px rgba(255,255,255,.2);flex:none}
.arts dd{margin:0;color:var(--mute)}

.end{padding:clamp(50px,8vh,90px) 0 0;text-align:center}
.end .txt{margin:14px auto 28px}
.end .go{position:relative;z-index:4}
.sky-foot{position:relative;height:var(--gh);margin-top:clamp(10px,4vh,40px);overflow:hidden}
.ground{position:absolute;inset:0}
.ground svg{display:block;width:100%;height:100%}
footer{position:absolute;left:0;right:0;bottom:calc(14px + env(safe-area-inset-bottom,0px));z-index:3;text-align:center;font-size:.95rem;font-weight:600;color:#54203f}
footer a{color:#54203f;display:inline-block;padding:8px}

@media (max-width:860px){
 .hero,.two,.two.flip{grid-template-columns:minmax(0,1fr)}
 .hero{padding-top:44px;gap:150px}
 .show::before{inset:-12% 0}
 .two.flip .pic{order:0}
 .kitten{right:4%}
 .emos button{padding:0 13px 0 10px}
 .pile{display:flex;overflow-x:auto;margin-inline:calc(clamp(18px,4vw,40px)*-1);padding:14px 26px 26px;scroll-snap-type:x proximity}
 .pile figure{flex:0 0 148px;margin:0 -6px;scroll-snap-align:center}
 .arts div{grid-template-columns:1fr}
 .arts dd{padding-left:27px}
}
@media (prefers-reduced-motion:no-preference){
 .drift{animation:drift 38s ease-in-out infinite alternate}.drift2{animation:drift 52s ease-in-out infinite alternate-reverse}.drift3{animation:drift 64s ease-in-out infinite alternate}
 .tail{transform-box:fill-box;transform-origin:0 100%;animation:wag 3.2s ease-in-out infinite}
 .eye{transform-box:fill-box;transform-origin:center;animation:blink 5s infinite}
 .purring .vib{animation:purr .09s linear infinite}
}
@media (prefers-reduced-motion:reduce){html{scroll-behavior:auto}.go,.canvas img,.pile figure{transition:none}}
@keyframes drift{from{transform:translateX(-16px)}to{transform:translateX(16px)}}
@keyframes wag{0%,100%{transform:rotate(-6deg)}50%{transform:rotate(9deg)}}
@keyframes blink{0%,94%,100%{transform:scaleY(1)}97%{transform:scaleY(.1)}}
@keyframes purr{50%{transform:translate(.7px,-.5px)}}
</style>
</head>
<body>
<canvas id="sky" aria-hidden="true"></canvas>
<main>
<div class="wrap hero">
 <div>
  <h1>Альбом с&nbsp;твоими эмоциями</h1>
  <p class="txt">Иногда чувство проще нарисовать, чем объяснить. Выбери, что с&nbsp;тобой сейчас, возьми кисть и&nbsp;сохрани рисунок в&nbsp;альбом. Котик посидит рядом.</p>
  <a class="go" href="../">Открыть альбом</a>
  <span class="free">Бесплатно, в&nbsp;браузере, без регистрации</span>
 </div>
 <div class="show" id="show">
  <div class="kitten" id="cat"><p class="say" id="say" aria-live="polite">Тихо и тепло. Мрр.</p><button type="button" aria-label="Погладить котика">@@CAT@@</button></div>
  <div class="canvas" id="canvas"><img class="on" src="img/calm.webp" width="1200" height="600" alt="Картина маслом: луна над тихим озером, холмы в дымке и камыш у берега" fetchpriority="high"></div>
  <div class="emos" id="emos" role="group" aria-label="Выбери эмоцию, и картина сменится"></div>
 </div>
</div>

<section><div class="wrap two">
 <div class="pic"><canvas id="pad" width="1200" height="600" aria-label="Маленький холст: проведи мышью или пальцем, чтобы нарисовать"></canvas>
  <div class="tray" id="tray" role="group" aria-label="Цвет краски"></div></div>
 <div><h2>Проведи по холсту</h2>
  <p class="txt">Здесь простая кисть, чтобы попробовать. В&nbsp;альбоме инструментов четырнадцать: масло ложится рельефом и&nbsp;смешивается прямо на&nbsp;холсте, акварель растекается, мел крошится.</p>
  <p class="txt">Все картины на&nbsp;этой странице нарисованы в&nbsp;самом альбоме.</p></div>
</div></section>

<section><div class="wrap two flip">
 <div class="pic"><img src="img/bucket.webp" width="1200" height="600" loading="lazy" alt="Абстрактная картина: петли розовой, синей и жёлтой краски, пролитой из качающегося ведра"></div>
 <div><h2>Ведро, которое слышит музыку</h2>
  <p class="txt">Включи свой трек, и&nbsp;ведро на&nbsp;верёвке начнёт качаться в&nbsp;такт, разливая краску. У&nbsp;каждой песни выходит своя картина.</p>
  <p class="txt">На&nbsp;компьютере ведро слушает звук системы или вкладки, на&nbsp;телефоне микрофон или твой аудиофайл.</p></div>
</div></section>

<section><div class="wrap">
 <h2>Всё, что ты&nbsp;чувствуешь, в&nbsp;одном альбоме</h2>
 <p class="txt">Рисунки и&nbsp;заметки сами раскладываются по&nbsp;эмоциям, а&nbsp;ещё можно завести свои категории. Любую запись открой крупно, рассмотри мазки или скачай картинкой.</p>
 <div class="pile" id="pile"></div>
</div></section>

<section><div class="wrap">
 <h2>Если не&nbsp;знаешь, с&nbsp;чего начать, спроси у&nbsp;художников</h2>
 <p class="txt">Для каждой эмоции в&nbsp;альбоме есть трое. Можно прочитать, что они чувствовали, посмотреть главную картину и&nbsp;взять их&nbsp;палитру.</p>
 <dl class="arts" id="arts"></dl>
</div></section>

<section><div class="wrap">
 <h2>Твои рисунки видишь только&nbsp;ты</h2>
 <p class="txt">Они хранятся в&nbsp;твоём браузере на&nbsp;этом устройстве и&nbsp;никуда не&nbsp;отправляются. Если очистить данные сайта, альбом тоже очистится, поэтому самое дорогое лучше скачать.</p>
 <p class="txt">На&nbsp;телефоне альбом можно добавить на&nbsp;главный экран через меню браузера. Он&nbsp;откроется как приложение и&nbsp;после первого запуска будет работать без интернета.</p>
</div></section>

<div class="end"><div class="wrap">
 <h2>Как ты сейчас?</h2>
 <p class="txt">Ответить можно цветом.</p>
 <a class="go" href="../">Открыть альбом</a>
</div></div>
</main>
<div class="sky-foot"><div class="ground" aria-hidden="true">@@BACK@@</div><div class="ground" aria-hidden="true">@@FRONT@@</div>
<footer><a href="https://github.com/whiteegoldd/emotions-app">Проект на GitHub</a></footer></div>
<script>
// Картины в img/ нарисованы движком самого альбома. Слова котика и художники те же, что в ../index.html (EMO_SAY, ART.A)
const E=[
['calm','Спокойствие','#3FA796','Тихо и тепло. Мрр.','Клод Моне, Ян Вермеер, Агнес Мартин','луна над тихим озером, холмы в дымке и камыш у берега',70],
['joy','Радость','#F2B705','Ура! Пусть радости будет больше.','Анри Матисс, Пьер Огюст Ренуар, Жоан Миро','большое солнце с лучами и мелкие цветы',28],
['sad','Грусть','#3B5BA5','Грустить нормально. Я посижу рядом.','Пабло Пикассо, Эдвард Хоппер, Исаак Левитан','лодка с фонарём под дождём в синем море',28],
['anger','Злость','#D1342F','Выплесни её на холст. Холст выдержит.','Франсиско Гойя, Кете Кольвиц, Жан-Мишель Баския','красно-чёрные изломы и вспышка в центре',55],
['fear','Тревога','#7A5C9E','Прямо сейчас ты в безопасности. Я рядом.','Эдвард Мунк, Джорджо де Кирико, Эгон Шиле','маленькая фигура на мосту перед фиолетовым вихрем',72],
['love','Любовь','#E86A92','Любовь — это прекрасно. И к себе тоже.','Густав Климт, Марк Шагал, Мэри Кассат','две розы рядом на розовом фоне',50],
['tired','Усталость','#8A8F99','Отдых — это не лень. Можно отдохнуть.','Жан-Франсуа Милле, Илья Репин, Эдгар Дега','домик со светом в окне под серым небом',85]];
const $=i=>document.getElementById(i),still=matchMedia('(prefers-reduced-motion:reduce)').matches;
const mk=(t,p={},...k)=>{const e=Object.assign(document.createElement(t),p);e.append(...k);return e};
const tint=(e,c)=>{e.style.setProperty('--e',c);return e};

// Эмоция: картина, свечение, слова котика
let now='calm';const pics={calm:$('canvas').firstElementChild};
function pic([k,n,,,,alt]){if(!pics[k]){pics[k]=mk('img',{src:'img/'+k+'.webp',alt:'Картина маслом: '+alt,width:1200,height:600});$('canvas').append(pics[k])}return pics[k]}
function pickEmo(e){now=e[0];const im=pic(e);$('show').style.setProperty('--c',e[2]);$('say').textContent=e[3];
 [...$('emos').children].forEach((b,i)=>b.setAttribute('aria-pressed',E[i]===e));
 im.decode().catch(()=>{}).then(()=>{if(now!==e[0])return;for(const k in pics){pics[k].classList.toggle('on',k===now);pics[k].setAttribute('aria-hidden',k!==now)}})}
E.forEach(e=>{const b=tint(mk('button',{type:'button'},mk('i'),e[1]),e[2]);b.onclick=()=>pickEmo(e);$('emos').append(b)});
pickEmo(E[0]);
addEventListener('load',()=>setTimeout(()=>E.forEach(pic),1200));

let pt;$('cat').querySelector('button').onclick=()=>{$('cat').classList.add('purring');$('say').textContent='Мрр-мрр…';clearTimeout(pt);pt=setTimeout(()=>{$('cat').classList.remove('purring');$('say').textContent=E.find(e=>e[0]===now)[3]},2600)};

E.forEach((e,i)=>{const im=mk('img',{src:'img/s-'+e[0]+'.webp',alt:'',loading:'lazy',width:600,height:300}),f=mk('figure',{},im,mk('figcaption',{textContent:e[1]}));
 f.style.setProperty('--r',[-4,2.5,-1.5,3.5,-3,1.5,4][i]+'deg');f.style.setProperty('--x',e[6]+'%');$('pile').append(f);
 $('arts').append(mk('div',{},tint(mk('dt',{},mk('i'),e[1]),e[2]),mk('dd',{textContent:e[4]})))});

// Пробный холст: кисть из отдельных волосков
(()=>{const cv=$('pad'),x=cv.getContext('2d'),W=1200,H=600;let col='#E86A92',last=null,id=null,hair=[],dir=0;
 const rgb=c=>[1,3,5].map(i=>parseInt(c.slice(i,i+2),16));
 const load=()=>{const[r,g,b]=rgb(col);hair=Array.from({length:34},(_,i)=>{const l=(Math.random()-.5)*56;return{o:(i/33-.5)*46+(Math.random()-.5)*3,w:1.6+Math.random()*2.6,c:`rgba(${r+l|0},${g+l|0},${b+l|0},.85)`}})};
 const weave=()=>{x.globalAlpha=1;x.fillStyle='#f6efec';x.fillRect(0,0,W,H);x.fillStyle='rgba(120,95,90,.07)';for(let i=0;i<W;i+=4)x.fillRect(i,0,1.5,H);for(let i=0;i<H;i+=4)x.fillRect(0,i,W,1.5)};
 const seg=(a,b)=>{const d=Math.atan2(b[1]-a[1],b[0]-a[0]),px=-Math.sin(d),py=Math.cos(d),qx=-Math.sin(dir),qy=Math.cos(dir);x.lineCap='round';
  for(const h of hair){x.strokeStyle=h.c;x.lineWidth=h.w;x.beginPath();x.moveTo(a[0]+qx*h.o,a[1]+qy*h.o);x.lineTo(b[0]+px*h.o,b[1]+py*h.o);x.stroke()}dir=d};
 const pos=e=>{const r=cv.getBoundingClientRect();return[(e.clientX-r.left)*W/r.width,(e.clientY-r.top)*H/r.height]};
 const move=e=>{if(id!==e.pointerId)return;for(const q of(e.getCoalescedEvents&&e.getCoalescedEvents().length?e.getCoalescedEvents():[e])){const p=pos(q);if(Math.hypot(p[0]-last[0],p[1]-last[1])<5)continue;if(dir===null)dir=Math.atan2(p[1]-last[1],p[0]-last[0]);seg(last,p);last=p}};
 cv.addEventListener('pointerdown',e=>{if(id!==null)return;id=e.pointerId;try{cv.setPointerCapture(id)}catch(_){}last=pos(e);dir=null;load()});
 cv.addEventListener('pointermove',move);
 for(const t of['pointerup','pointercancel','lostpointercapture'])cv.addEventListener(t,e=>{if(e.pointerId===id)id=null});
 const swatch=[...['бирюзовая','жёлтая','синяя','красная','фиолетовая','розовая','серая'].map((n,i)=>[n,E[i][2]]),['белая','#FFFFFF']];
 swatch.forEach(([n,c])=>{const b=tint(mk('button',{type:'button',className:'p'}),c);b.setAttribute('aria-label','Краска: '+n);b.setAttribute('aria-pressed',c===col);
  b.onclick=()=>{col=c;$('tray').querySelectorAll('.p').forEach(o=>o.setAttribute('aria-pressed',o===b))};$('tray').append(b)});
 $('tray').append(mk('button',{type:'button',className:'clr',textContent:'Стереть',onclick:weave}));
 weave();
 // Первый мазок уже на холсте: видно, что здесь рисуют
 const wave=(c,y,a,f)=>{col=c;load();dir=null;let p=[90,y+Math.sin(f)*a];for(let i=1;i<=70;i++){const q=[90+i*12,y+Math.sin(f+i*.09)*a];if(dir===null)dir=Math.atan2(q[1]-p[1],q[0]-p[0]);seg(p,q);p=q}};
 wave('#F2B705',330,70,0);wave('#E86A92',385,70,.35)})();

// Звёзды
(()=>{const s=$('sky'),x=s.getContext('2d');let w=0,h=0;
 const draw=()=>{const nw=document.documentElement.clientWidth,nh=Math.min(document.body.scrollHeight,9000);if(nw===w&&Math.abs(nh-h)<80)return;w=nw;h=nh;s.width=w;s.height=h;s.style.height=h+'px';let r=7;const R=()=>(r=r*16807%2147483647)/2147483647;
  for(let i=0,n=w*h/9000;i<n;i++){const y=R()*h;x.globalAlpha=(.25+R()*.6)*(1-y/h*.75);x.fillStyle=R()>.8?'#f7d9e8':'#fff';x.beginPath();x.arc(R()*w,y,.4+R()*1.1,0,7);x.fill()}};
 draw();addEventListener('load',draw);addEventListener('resize',draw)})();
</script>
</body>
</html>
