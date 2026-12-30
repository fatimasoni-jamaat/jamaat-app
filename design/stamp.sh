#!/bin/sh
# Run after changing tokens.css or components.css, before committing.
# Puts a fingerprint of each style file in the pages that use it, so a browser
# can never pair a new page with an old style file it saved earlier.
cd "$(dirname "$0")/.." || exit 1
for f in tokens components; do
  v=$(shasum "design/$f.css" | cut -c1-8)
  sed -i.bak -E "s#(href=\"[^\"]*$f\.css)[^\"]*\"#\1?v=$v\"#" prototype/index.html design/index.html
done
rm -f prototype/index.html.bak design/index.html.bak
