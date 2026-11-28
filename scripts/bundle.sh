#!/usr/bin/env bash
set -euo pipefail

rm -rf dist
mkdir -p dist

npx esbuild src/hyperstim.ts --bundle --format=esm --outfile=dist/hyperstim.js
npx esbuild src/hyperstim.ts --bundle --format=esm --minify --outfile=dist/hyperstim.min.js

COMMIT_HASH=$(git rev-parse HEAD 2> /dev/null || echo "unknown version")

for file in dist/hyperstim.js dist/hyperstim.min.js; do
    sed -i "1i// HyperStim $COMMIT_HASH" "$file"
done
