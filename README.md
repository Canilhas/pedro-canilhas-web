# Pedro Canilhas — web personal

Web estática (HTML + JavaScript, sin framework ni build). Se abre con `index.html`.

## Estructura
| Archivo / carpeta | Qué es |
|---|---|
| `index.html` | La página completa (estilos y lógica dentro) |
| `i18n.js` | Textos en 6 idiomas (es, pt, en, fr, zh, ar) |
| `portfolio-fotos.js` + `portfolio/` | Fotos de las tarjetas del portfolio (generadas) |
| `proximos-eventos.js` + `proximos-eventos/` | Próximos eventos y sus carteles |
| `historia/` | Fotos de cada etapa de la Historia |
| `clientes/` | Logos del carrusel de clientes |
| `eventos/`, `reels/`, `sites/` | Fotos de presentador, portadas de vídeos y webs |
| `_redirects`, `404.html` | URLs internas (/portfolio, /historia…) y páginas inexistentes |

## Actualizar fotos del portfolio
Las fotos originales van en `fotos-portfolio/` (una subcarpeta por tarjeta, no se suben al repositorio):

```bash
python3 actualizar-fotos.py
```

## Probar en local
```bash
python3 -m http.server 8000
```
y abrir http://localhost:8000

## Publicar
Cualquier hosting estático sirve (GitHub Pages, Cloudflare Pages, Netlify). Para Cloudflare Pages por subida directa: `sh preparar-cloudflare.sh` genera `web-cloudflare.zip`.
