#!/usr/bin/env sh
# build.sh — run by Cloudflare Pages before deployment
# Injects a BUILD_TIMESTAMP constant into index.html

set -e

TS=$(date -u '+%Y-%m-%d %H:%M UTC')

# Replace the placeholder string in index.html
sed -i "s/typeof BUILD_TIMESTAMP !== 'undefined' ? BUILD_TIMESTAMP : 'local'/\"${TS}\"/" index.html

echo "Build timestamp injected: ${TS}"
