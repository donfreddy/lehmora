#!/usr/bin/env bash
# Renders the four Open Graph images from og.html into public/.
# Needs Google Chrome and the project's node_modules (for the fonts).
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
public="$here/../../public"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
profile="$(mktemp -d)"
trap 'rm -rf "$profile"' EXIT

for variant in fr en engineering-fr engineering-en; do
  "$chrome" --headless=new --disable-gpu --hide-scrollbars \
    --allow-file-access-from-files --user-data-dir="$profile" \
    --force-device-scale-factor=1 --window-size=1200,630 \
    --virtual-time-budget=3000 \
    --screenshot="$public/og-$variant.png" \
    "file://$here/og.html?v=$variant" 2>/dev/null
  echo "public/og-$variant.png"
done
