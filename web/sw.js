// Service worker do Santo Terço: guarda o app no aparelho para que ele abra
// sem internet. Estratégia:
//  - Páginas e arquivos de código: rede primeiro (pega a versão nova quando
//    há internet) e, sem internet, usa a cópia guardada.
//  - Demais arquivos (imagens, fontes, wasm): cópia guardada primeiro,
//    atualizada em segundo plano.
// Ao publicar uma versão nova, o build troca VERSAO automaticamente
// (ver .github/workflows/build.yml); isso limpa os caches antigos.
const VERSAO = 'dev';
const CACHE = 'santo-terco-' + VERSAO;

const ESSENCIAIS = [
  './',
  'index.html',
  'manifest.json',
  'flutter_bootstrap.js',
  'main.dart.js',
  'assets/AssetManifest.bin',
  'assets/FontManifest.json',
  'icons/Icon-192.png',
  'assets/assets/images/santa_maria_maggiore.jpg',
  'assets/assets/fonts/NotoSans-Regular.ttf',
  'assets/assets/fonts/NotoSans-Italic.ttf',
  'assets/assets/fonts/NotoSans-Medium.ttf',
  'assets/assets/fonts/NotoSans-SemiBold.ttf',
  'assets/assets/fonts/NotoSans-Bold.ttf',
  'assets/assets/fonts/NotoSansSymbols-Cross.ttf',
  'assets/fonts/MaterialIcons-Regular.otf',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE)
      .then((cache) => Promise.all(
        ESSENCIAIS.map((url) => cache.add(url).catch(() => null))))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((nomes) => Promise.all(nomes
        .filter((n) => n.startsWith('santo-terco-') && n !== CACHE)
        .map((n) => caches.delete(n))))
      .then(() => self.clients.claim())
  );
});

function guardar(request, response) {
  if (response && response.ok && response.type === 'basic') {
    const copia = response.clone();
    caches.open(CACHE).then((cache) => cache.put(request, copia));
  }
  return response;
}

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;
  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return;

  const ehCodigo = request.mode === 'navigate' ||
    /\.(html|js|json|mjs)$/.test(url.pathname) || url.pathname.endsWith('/');

  if (ehCodigo) {
    event.respondWith(
      fetch(request)
        .then((resp) => guardar(request, resp))
        .catch(() => caches.match(request, { ignoreSearch: true })
          .then((r) => r ||
            (request.mode === 'navigate' ? caches.match('index.html') : r)))
    );
  } else {
    event.respondWith(
      caches.match(request).then((guardado) => {
        const daRede = fetch(request)
          .then((resp) => guardar(request, resp))
          .catch(() => guardado);
        return guardado || daRede;
      })
    );
  }
});

// A página envia a lista de arquivos que já carregou antes de este service
// worker assumir o controle (motor gráfico, fontes, imagens), para que tudo
// fique guardado já na primeira visita.
self.addEventListener('message', (event) => {
  const data = event.data || {};
  if (data.tipo !== 'guardar' || !Array.isArray(data.urls)) return;
  event.waitUntil(caches.open(CACHE).then((cache) => Promise.all(
    data.urls
      .filter((u) => new URL(u).origin === self.location.origin)
      .map((u) => cache.match(u).then((ja) => ja || cache.add(u).catch(() => null)))
  )));
});
