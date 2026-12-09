#!/usr/bin/env bash
# Rebuild docs/capability-statement-pgj-v2.pdf from the HTML source.
# The published PDF was printed by headless Chrome. On this Linux image,
# Georgia and Arial are not installed; alias them to Tinos and Arimo so the
# page keeps the same look as the previous file.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/_private/capability-statement-source.html"
OUT="$ROOT/docs/capability-statement-pgj-v2.pdf"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/fonts.conf" << 'EOF'
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
  <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
  <alias binding="strong">
    <family>Georgia</family>
    <prefer><family>Tinos</family></prefer>
  </alias>
  <alias binding="strong">
    <family>Arial</family>
    <prefer><family>Arimo</family></prefer>
  </alias>
  <alias binding="strong">
    <family>Helvetica</family>
    <prefer><family>Arimo</family></prefer>
  </alias>
  <alias binding="strong">
    <family>serif</family>
    <prefer><family>Tinos</family></prefer>
  </alias>
  <alias binding="strong">
    <family>sans-serif</family>
    <prefer><family>Arimo</family></prefer>
  </alias>
</fontconfig>
EOF
FONTCONFIG_FILE="$TMP/fonts.conf" timeout 25s google-chrome \
  --headless \
  --disable-gpu \
  --no-sandbox \
  --disable-dev-shm-usage \
  --user-data-dir="$TMP/chrome" \
  --no-pdf-header-footer \
  --print-to-pdf="$OUT" \
  "file://$SRC" || true
test -s "$OUT"
echo "Wrote $OUT"
