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
for f in i18n.js portfolio-fotos.js proximos-eventos.js logo-color.png logo-lines.png pedro.jpg firma.png; do
  cp "$f" "$OUT/"
done
for d in clientes eventos historia portfolio reels sites proximos-eventos; do
  cp -R "$d" "$OUT/"
done

# 3. URLs internas (/portfolio, /historia...) -> su sección
cat > "$OUT/_redirects" <<'EOF'
/inicio      /              301
/servicios   /#servicios    301
/portfolio   /#portfolio    301
/historia    /#historia     301
/contacto    /#contacto     301
EOF

# 4. Cualquier otra ruta que no exista -> portada
cat > "$OUT/404.html" <<'EOF'
<!DOCTYPE html><html lang="es"><head><meta charset="utf-8"><title>Pedro Canilhas</title>
<meta http-equiv="refresh" content="0; url=/"></head><body><a href="/">Pedro Canilhas</a></body></html>
EOF

# 5. Limpieza y ZIP (index.html en la raíz)
find "$OUT" -name ".DS_Store" -delete
rm -f "$SRC/web-cloudflare.zip"
(cd "$OUT" && zip -qr -X "$SRC/web-cloudflare.zip" .)
echo "Carpeta: $OUT"
echo "ZIP:     $SRC/web-cloudflare.zip"
