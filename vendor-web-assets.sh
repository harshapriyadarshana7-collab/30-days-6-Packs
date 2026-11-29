#!/usr/bin/env bash
# Bundles Tailwind, Font Awesome and the Inter font into the APK so the app
# works fully offline, then points index.html at the local copies.
set -euo pipefail

WWW="$(cd "$(dirname "$0")/.." && pwd)/app/src/main/assets/www"
V="$WWW/vendor"
mkdir -p "$V/fa/css" "$V/fa/webfonts" "$V/fonts"

FA="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1"
curl -fsSL "https://cdn.tailwindcss.com/3.4.1" -o "$V/tailwind.js"
curl -fsSL "$FA/css/all.min.css" -o "$V/fa/css/all.min.css"
for f in fa-solid-900 fa-regular-400 fa-brands-400 fa-v4compatibility; do
  curl -fsSL "$FA/webfonts/$f.woff2" -o "$V/fa/webfonts/$f.woff2"
  curl -fsSL "$FA/webfonts/$f.ttf"   -o "$V/fa/webfonts/$f.ttf"
done
curl -fsSL "https://cdn.jsdelivr.net/npm/@fontsource-variable/inter@5.0.16/files/inter-latin-wght-normal.woff2" \
  -o "$V/fonts/inter-latin-wght-normal.woff2"

cat > "$V/fonts/inter.css" <<'CSS'
@font-face {
  font-family: 'Inter';
  font-style: normal;
  font-display: swap;
  font-weight: 100 900;
  src: url(./inter-latin-wght-normal.woff2) format('woff2');
}
CSS

sed -i \
  -e 's#https://cdn.tailwindcss.com/3.4.1#vendor/tailwind.js#' \
  -e 's#https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css#vendor/fa/css/all.min.css#' \
  -e 's#https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap#vendor/fonts/inter.css#' \
  "$WWW/index.html"

echo "Vendored assets:"; find "$V" -type f | sed "s#$WWW/##"
grep -n 'vendor/' "$WWW/index.html"
