#!/bin/bash
# Copies the game (../index.html) into the Android app.
# It drops the design-notes section, removes the Google Fonts links (the app works offline),
# and uses a bundled Fredoka font if you put one at app/src/main/assets/www/fonts/Fredoka.ttf.
# Run it every time you change the game, before building.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/../index.html"
out="$here/app/src/main/assets/www"
mkdir -p "$out/fonts"

font=""
if [ -f "$out/fonts/Fredoka.ttf" ]; then
  font='<style>@font-face{font-family:Fredoka;src:url(fonts/Fredoka.ttf) format("truetype");font-weight:300 700}</style>'
fi

FONT="$font" perl -0pe '
  s{<link rel="preconnect"[^>]*>\n}{}g;
  s{<link href="https://fonts\.googleapis\.com[^>]*>\n}{$ENV{FONT}\n};
  s{<section class="doc">.*?</section>\n}{}s;
' "$src" > "$out/index.html"

if grep -q 'fonts.googleapis\|class="doc"' "$out/index.html"; then
  echo "Something was not stripped from index.html; check the patterns in sync-web.sh" >&2
  exit 1
fi
echo "Copied the game to $out/index.html ($(wc -c < "$out/index.html" | tr -d ' ') bytes)."
[ -n "$font" ] && echo "Using the bundled Fredoka font." || echo "No Fredoka.ttf found: the app will use the phone's system font."
