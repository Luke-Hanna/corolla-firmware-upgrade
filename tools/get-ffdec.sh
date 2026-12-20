#!/usr/bin/env bash
# Fetch JPEXS Free Flash Decompiler (compiles the UI's ActionScript) into
# tools/ffdec/. Needs Java 17+. Prints the path of ffdec.jar.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
version=${FFDEC_VERSION:-26.5.0}
dest="$root/tools/ffdec"
zip="$root/tools/cache/ffdec_${version}.zip"
url="https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip"

if [ -f "$dest/ffdec.jar" ]; then echo "$dest/ffdec.jar"; exit 0; fi
mkdir -p "$(dirname "$zip")" "$dest"
[ -f "$zip" ] || curl -fL --retry 3 -o "$zip" "$url"
unzip -q -o "$zip" -d "$dest"
echo "$dest/ffdec.jar"
