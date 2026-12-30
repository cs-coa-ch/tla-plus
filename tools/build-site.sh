#!/usr/bin/env bash
# Collects the built PDFs and writes an index page for GitHub Pages.
# Usage: tools/build-site.sh [OUTPUT_DIR]     (default: _site; run `make` first)
set -euo pipefail
cd "$(dirname "$0")/.."
out=${1:-_site}
mkdir -p "$out"

{
  cat <<'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>TLA+ and PlusCal: lecture slides</title>
<style>
  body { font: 1.05rem/1.6 system-ui, sans-serif; max-width: 42rem; margin: 2rem auto; padding: 0 1rem; }
</style>
</head>
<body>
<h1>TLA+ and PlusCal: a gentle introduction for practitioners</h1>
<p>Lecture slides by Marko Ristin. Sources and example specs:
<a href="https://github.com/cs-coa-ch/tla-plus">github.com/cs-coa-ch/tla-plus</a></p>
<ul>
HTML
  for dir in [0-9][0-9]-*/ appendix-*/; do
    dir=${dir%/}
    pdf="tla-plus-$dir.pdf"
    cp "$dir/$pdf" "$out/"
    title=$(sed -n 's/^\\title{\(.*\)}$/\1/p' "$dir/slides.tex")
    [ -n "$title" ] || { echo "No \\title in $dir/slides.tex" >&2; exit 1; }
    echo "<li><a href=\"$pdf\">$title</a></li>"
  done
  echo '</ul>'
  echo '</body>'
  echo '</html>'
} > "$out/index.html"
