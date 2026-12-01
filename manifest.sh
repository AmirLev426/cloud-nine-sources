#!/bin/sh
# Writes sources.json for a release and prints the line to paste in Cloud Nine (Settings → Sources).
#   sh manifest.sh OUTDIR BASE_URL VERSION
set -eu
OUT=$1; BASE=$2; V=$3
sum() { sha256sum "$OUT/$1" | cut -d' ' -f1; }
cat > "$OUT/sources.json" <<J
{"name": "Cloud Nine Sources", "version": "$V",
 "files": {"x86_64": {"url": "$BASE/cloud-nine-sources-x64.tar.gz", "sha256": "$(sum cloud-nine-sources-x64.tar.gz)"},
           "aarch64": {"url": "$BASE/cloud-nine-sources-arm64.tar.gz", "sha256": "$(sum cloud-nine-sources-arm64.tar.gz)"}}}
J
echo "$BASE/sources.json#sha256=$(sum sources.json)"
