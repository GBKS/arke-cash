#!/bin/bash
# Builds the press kit served at /press into public/press/.
#
#   scripts/build-press-kit.sh
#
# Inputs:
#   press-kit/screens.txt       which plain screenshots go in the zip
#   press-kit/slides/NN-*.jpg   finished slides, 1920x1080, in deck order
#   press-kit/icon/*.png        app icons, if present (otherwise taken from
#                               the app repo)
#   press-kit/logo/*.svg        logo files, if present (otherwise a wordmark
#                               is drawn from DM Serif Display)
#   content/press.md            the page copy, also shipped in the zip
#   Arke-sessions/screenshots   override with SCREENS_SOURCE
#   the Arke app repo           for the app icon; override with ARKE_REPO
#
# Needs ImageMagick 7 (magick), potrace and zip.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORKSPACE="$(dirname "$ROOT")"
SCREENS_SOURCE="${SCREENS_SOURCE:-$WORKSPACE/Arke-sessions/screenshots}"
ARKE_REPO="${ARKE_REPO:-$WORKSPACE/Arke}"
KIT="$ROOT/press-kit"
OUT="$ROOT/public/press"
FONT="$ROOT/public/assets/fonts/DMSerifDisplay-Regular.ttf"
ICON="$ARKE_REPO/ArkeMobile/Assets.xcassets/AppIcon.appiconset/arke-icon.png"

GOLD='#F8D175'
BROWN='#291400'

TMP="$(mktemp -d)"
trap 'rm -rf "${TMP:?}"' EXIT

rm -rf "${OUT:?}"
mkdir -p "$OUT/logo" "$OUT/icon" "$OUT/screenshots" "$OUT/imagery" "$OUT/previews" "$OUT/slides"

# Logo ------------------------------------------------------------------

if ls "$KIT"/logo/*.svg >/dev/null 2>&1; then
  # Real logo files win. Each SVG also gets a 2000 px wide PNG.
  for svg in "$KIT"/logo/*.svg; do
    name="$(basename "$svg" .svg)"
    cp "$svg" "$OUT/logo/$name.svg"
    magick -background none -density 600 "$svg" -resize 2000x "$OUT/logo/$name.png"
  done
else
  # Wordmark set in DM Serif Display and traced to paths. The open leg of
  # the k next to the round é reads as a wider gap than between the other
  # letters, so the é moves left by KE_KERN thousandths of the font size.
  KE_KERN=40
  ark_advance="$(magick xc: -font "$FONT" -pointsize 1000 -debug annotate -annotate 0 "Ark" null: 2>&1 \
    | grep -oE 'width: [0-9.]+' | head -1 | awk '{ printf "%d", $2 }')"
  wordmark() { # background fill pointsize border output
    local size="$3"
    magick -size "$(( size * 3 ))x$(( size * 2 ))" xc:"$1" -font "$FONT" -pointsize "$size" -fill "$2" \
      -annotate "+$(( size / 10 ))+$(( size * 3 / 2 ))" "Ark" \
      -annotate "+$(( size / 10 + (ark_advance - KE_KERN) * size / 1000 ))+$(( size * 3 / 2 ))" "é" \
      -trim +repage -bordercolor "$1" -border "$4" "$5"
  }
  wordmark white black 1000 80 "$TMP/wordmark.pbm"
  for variant in dark:$BROWN gold:$GOLD white:#FFFFFF; do
    name="${variant%%:*}"
    color="${variant#*:}"
    potrace "$TMP/wordmark.pbm" -s --tight --color "$color" -o "$OUT/logo/arke-wordmark-$name.svg"
    wordmark none "$color" 600 60 "$OUT/logo/arke-wordmark-$name.png"
  done
fi

# App icon --------------------------------------------------------------

# Icons in press-kit/icon/ are used as they are. Without them, the icon is
# taken from the app repo and resized.
if ls "$KIT"/icon/*.png >/dev/null 2>&1; then
  cp "$KIT"/icon/*.png "$OUT/icon/"
else
  for size in 1024 512 180; do
    magick "$ICON" -resize "${size}x${size}" "$OUT/icon/arke-icon-$size.png"
  done
fi

# Screenshots -----------------------------------------------------------

# Plain full-resolution screenshots, for directories and editors who lay
# them out themselves. They ship in the zip only; the page links to the
# screen gallery instead.
grep -v '^#' "$KIT/screens.txt" | while read -r id source; do
  [ -n "$id" ] || continue
  magick "$SCREENS_SOURCE/$source.png" -strip "$OUT/screenshots/arke-$id.png"
done

# Slides ----------------------------------------------------------------

# Finished 1920x1080 slides, named NN-name.jpg so they sort in deck order.
# Each ships as arke-slide-<name>.jpg; all of them also as one PDF.
slides=()
for src in "$KIT"/slides/*.jpg; do
  [ -f "$src" ] || continue
  name="$(basename "$src" .jpg)"
  name="${name#[0-9][0-9]-}"
  slides+=("$name")
  cp "$src" "$OUT/slides/arke-slide-$name.jpg"
  magick "$src" -resize 960x -quality 80 "$OUT/previews/slide-$name.webp"
done
if [ "${#slides[@]}" -gt 0 ]; then
  magick "$KIT"/slides/*.jpg -compress jpeg -quality 88 "$OUT/slides/arke-slides.pdf"
fi

# Brand imagery ---------------------------------------------------------

for name in cover-3 bright-beige black-snakeskin red light-pink-blue dark-red-blue picnic-blanket tulips mushrooms; do
  src="$ROOT/public/assets/images/$name@2x.jpg"
  [ -f "$src" ] || src="$ROOT/public/assets/images/$name.jpg"
  cp "$src" "$OUT/imagery/arke-$name.jpg"
  magick "$src" -resize 800x -quality 80 "$OUT/previews/imagery-$name.webp"
done

# Zip -------------------------------------------------------------------

mkdir -p "$TMP/arke-press-kit"
cp -R "$OUT/logo" "$OUT/icon" "$OUT/slides" "$OUT/screenshots" "$OUT/imagery" "$TMP/arke-press-kit/"
# The page copy without its front matter.
{
  echo '# Arké press kit'
  echo
  echo 'Online at https://arke.cash/press/'
  awk 'n < 2 && /^---$/ { n++; next } n >= 2' "$ROOT/content/press.md"
} > "$TMP/arke-press-kit/README.md"
(cd "$TMP" && zip -qr -X "$OUT/arke-press-kit.zip" arke-press-kit)

# What the /press page lists.
{
  printf '{\n  "zipBytes": %s,\n  "logos": [' "$(stat -f %z "$OUT/arke-press-kit.zip")"
  ls "$OUT/logo" | sed -n 's/\.svg$//p' | awk '{ printf "%s\"%s\"", (NR > 1 ? ", " : ""), $0 }'
  printf '],\n  "slides": ['
  ls "$KIT/slides" 2>/dev/null | sed -n 's/^[0-9][0-9]-//; s/\.jpg$//p' | awk '{ printf "%s\"%s\"", (NR > 1 ? ", " : ""), $0 }'
  printf '],\n  "slidesPdfBytes": %s' "$(stat -f %z "$OUT/slides/arke-slides.pdf" 2>/dev/null || echo 0)"
  printf ',\n  "imagery": ['
  ls "$OUT/imagery" | sed 's/^arke-//; s/\.jpg$//' | awk '{ printf "%s\"%s\"", (NR > 1 ? ", " : ""), $0 }'
  printf ']\n}\n'
} > "$ROOT/app/data/press-kit.json"

du -sh "$OUT/arke-press-kit.zip"
