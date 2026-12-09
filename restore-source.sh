#!/usr/bin/env bash
# Rebuild the Eleventy source archive from the base64 chunks in source/.
# Usage: ./restore-source.sh [output-dir]   (default output dir: shoppi-source)
set -euo pipefail
cd "$(dirname "$0")"
out="${1:-shoppi-source}"
cat source/src.*.b64 | base64 -d > shoppi-source.zip
sha256sum -c source/src.sha256
rm -rf "$out"
unzip -q shoppi-source.zip -d "$out"
echo "restored into $out/ ($(find "$out" -type f | wc -l) files)"
