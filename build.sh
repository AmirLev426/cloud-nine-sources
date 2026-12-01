#!/bin/sh
# Builds the add-on for one architecture: Octo-Fiesta v0.11 + patches/, self-contained for Alpine (musl).
#   sh build.sh x64|arm64 OUTDIR      (needs Docker; the result is OUTDIR/cloud-nine-sources-<arch>.tar.gz)
set -eu
ARCH=$1; OUT=$(mkdir -p "$2" && cd "$2" && pwd); REF=b6a48b8b4d790baa9794ce9d9712e186e388a91a   # tag v0.11
VERSION=${VERSION:-0.11.0-cn8}
here=$(cd "$(dirname "$0")" && pwd)
docker run --rm -v "$here:/addon:ro" -v "$OUT:/out" -e ARCH="$ARCH" -e REF="$REF" -e VERSION="$VERSION" \
  mcr.microsoft.com/dotnet/sdk:9.0 sh -euc '
    cd /tmp && git init -q src && cd src
    git fetch -q --depth 1 https://github.com/V1ck3s/octo-fiesta "$REF" && git checkout -q FETCH_HEAD
    for p in album-dedup download-external artist-page; do git apply "/addon/patches/$p.patch"; done
    [ "$ARCH" != x64 ] || dotnet test octo-fiesta.Tests -c Release --nologo -v q
    dotnet publish octo-fiesta/octo-fiesta.csproj -c Release -r "linux-musl-$ARCH" --self-contained true \
      -p:Version="$VERSION" --nologo -v q -o /tmp/pkg/app
    cp /addon/run /addon/LICENSE /tmp/pkg/ && chmod 755 /tmp/pkg/run /tmp/pkg/app/octo-fiesta
    tar -C /tmp/pkg --owner=0 --group=0 -czf "/out/cloud-nine-sources-$ARCH.tar.gz" .
    chown "$(stat -c %u /out):$(stat -c %g /out)" "/out/cloud-nine-sources-$ARCH.tar.gz"'
echo "built $OUT/cloud-nine-sources-$ARCH.tar.gz"
