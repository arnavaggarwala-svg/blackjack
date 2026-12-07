#!/bin/sh
# Usage: ./release.sh 2026.12.08-1
# Stamps a new version into the game, the offline cache and version.json,
# so installed apps offer the update the next time they open.
set -e
V="$1"; [ -n "$V" ] || { echo "usage: ./release.sh VERSION"; exit 1; }
sed -i "s/const APP_VERSION='[^']*'/const APP_VERSION='$V'/" index.html
sed -i "s/const VERSION = '[^']*'/const VERSION = 'bj-$V'/" sw.js
printf '{"v":"%s"}\n' "$V" > version.json
grep -q "APP_VERSION='$V'" index.html && grep -q "bj-$V" sw.js && echo "Version set to $V"
