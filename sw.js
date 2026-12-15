// Офлайн-режим. С интернетом всё берётся с сайта (свежая версия), копия кладётся в кэш;
// без интернета страница, иконка и шрифт отдаются из кэша. version.json не кэшируется (это проверка обновлений).
const CACHE = 'emo-v1';
const FONTS = 'emo-fonts-v1';
const CORE = ['./', 'index.html', 'icon.png', 'manifest.json'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(CORE.map(u => new Request(u, { cache: 'reload' })))).then(() => self.skipWaiting()));
});

self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(keys => Promise.all(keys.filter(k => k !== CACHE && k !== FONTS).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});

// Сеть с ограничением по времени: при плохой связи через 5 с берём копию из кэша
function net(url, opts, ms) {
  return new Promise((ok, fail) => {
    const t = setTimeout(() => fail(new Error('timeout')), ms);
    fetch(url, opts).then(r => { clearTimeout(t); ok(r); }, e => { clearTimeout(t); fail(e); });
  });
}

self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);

  // Шрифт Onest с Google: из кэша, в фоне обновляем
  if (url.hostname === 'fonts.googleapis.com' || url.hostname === 'fonts.gstatic.com') {
    e.respondWith(caches.open(FONTS).then(async c => {
      const hit = await c.match(req);
      const fresh = fetch(req).then(r => { if (r.ok || r.type === 'opaque') c.put(req, r.clone()); return r; }).catch(() => hit);
      return hit || fresh;
    }));
    return;
  }

  if (url.origin !== location.origin) return;           // чужие сайты (Mur и т.п.) не трогаем
  if (url.pathname.endsWith('/version.json')) return;   // проверка обновлений идёт только в сеть

  const isPage = req.mode === 'navigate';
  const root = new URL(self.registration.scope).pathname;
  // Приложение лежит в кэше под index.html; другие страницы (сайт about/) под своим адресом, чтобы не подменять его
  const key = !isPage ? req : (url.pathname === root || url.pathname === root + 'index.html') ? 'index.html' : url.pathname;
  e.respondWith((async () => {
    const c = await caches.open(CACHE);
    try {
      // no-cache: браузер переспрашивает сайт (дёшево, ответ 304), поэтому новая версия видна сразу
      const r = await net(isPage ? url.pathname : req, { cache: 'no-cache', credentials: 'same-origin' }, 5000);
      if (r.ok) c.put(key, r.clone());
      return r;
    } catch (err) {
      const hit = isPage ? (await c.match(key)) || (await c.match('index.html')) || (await c.match('./'))
                         : await c.match(req, { ignoreSearch: true });
      if (hit) return hit;
      throw err;
    }
  })());
});
