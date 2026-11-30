// Service worker simples: guarda a "casca" do app para abrir rápido.
// Dados e arquivos (Supabase) sempre vêm da internet.
const CACHE = 'vivendo-o-novo-v17';
const CASCA = ['./', './index.html', './manifest.json', './icon-192.png', './icon-512.png', './logo.png', './logo-simbolo.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(CASCA)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', e => {
  const req = e.request;
  const url = new URL(req.url);
  if (req.method !== 'GET' || url.origin !== self.location.origin) return;
  // rede primeiro (sempre a versão mais nova); se estiver sem internet, usa o que está guardado
  e.respondWith(
    fetch(req).then(res => {
      const copia = res.clone();
      caches.open(CACHE).then(c => c.put(req, copia));
      return res;
    }).catch(() => caches.match(req).then(r => r || caches.match('./index.html')))
  );
});
