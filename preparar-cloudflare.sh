#!/bin/sh
# Genera web-cloudflare.zip (Cloudflare Pages · Direct Upload) con solo lo publicable.
# Uso:  sh preparar-cloudflare.sh  [carpeta-de-trabajo opcional]
set -e
cd "$(dirname "$0")"
SRC="$(pwd)"
OUT="${1:-$(mktemp -d)}/web-cloudflare"
mkdir -p "$OUT"
find "$OUT" -mindepth 1 -delete

# 1. La página (index.html ya lleva su cabecera HTML completa)
cp index.html "$OUT/index.html"

# 2. Scripts e imágenes que usa la web
for f in i18n.js portfolio-fotos.js proximos-eventos.js ultimos-trabajos.js logo-color.png logo-lines.png pedro.jpg firma.png; do
  cp "$f" "$OUT/"
done
for d in clientes eventos historia portfolio reels sites proximos-eventos ultimos-trabajos; do
  cp -R "$d" "$OUT/"
done

# 3. URLs internas (/portfolio, /historia...) -> su sección
cp _redirects "$OUT/_redirects"

# 4. Cualquier otra ruta que no exista -> portada
cp 404.html "$OUT/404.html"

# 5. Limpieza y ZIP (index.html en la raíz)
find "$OUT" \( -name ".DS_Store" -o -name ".gitkeep" \) -delete
rm -f "$SRC/web-cloudflare.zip"
(cd "$OUT" && zip -qr -X "$SRC/web-cloudflare.zip" .)
echo "Carpeta: $OUT"
echo "ZIP:     $SRC/web-cloudflare.zip"
