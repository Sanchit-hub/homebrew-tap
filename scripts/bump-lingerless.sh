#!/bin/bash
# Points Formula/lingerless.rb at the latest Lingerless release.
# Prints the new version, or nothing if the formula is already current.
# Usage: scripts/bump-lingerless.sh [tag]   (default: latest GitHub release)
set -euo pipefail
FORMULA=Formula/lingerless.rb
TAG="${1:-$(gh release view -R Sanchit-hub/lingerless --json tagName -q .tagName)}"
CURRENT="v$(sed -nE 's#.*/refs/tags/v([0-9][0-9.]*)\.tar\.gz".*#\1#p' "$FORMULA")"
if [[ "$TAG" == "$CURRENT" ]]; then exit 0; fi
URL="https://github.com/Sanchit-hub/lingerless/archive/refs/tags/$TAG.tar.gz"
SHA="$(curl -fsSL --retry 3 "$URL" | shasum -a 256 | cut -d' ' -f1)"
[[ ${#SHA} -eq 64 ]] || { echo "could not download $URL" >&2; exit 1; }
sed -i.bak -E "s#^  url \".*\"#  url \"$URL\"#; s#^  sha256 \".*\"#  sha256 \"$SHA\"#" "$FORMULA" && rm -f "$FORMULA.bak"
echo "${TAG#v}"
