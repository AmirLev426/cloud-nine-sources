# Cloud Nine Sources

An optional add-on for [Cloud Nine](https://github.com/AmirLev426/cloud-nine): [Octo-Fiesta](https://github.com/V1ck3s/octo-fiesta)
v0.11 with Cloud Nine's fixes, packaged so Cloud Nine can run it. With it, music apps that search the server also
find songs from Deezer, and playing one saves it into the library.

## ⚠ Read this first
For **personal use only**. Downloading from Deezer may break its terms of service and copyright law where you
live, and you are responsible for what you download and share. It needs the **ARL** (a login cookie) of a
Deezer account: use a throwaway free account and **never share it**.

If you can, buy the music you love (Bandcamp, the artist's own shop): it's how artists get paid.

## Turn it on
1. Open the latest [release](../../releases/latest) and copy the line in its notes
   (`https://…/sources.json#sha256=…`).
2. Cloud Nine → **Settings → Sources** → paste it, and the Deezer ARL as the key → **Turn on**.

Guests don't do anything. The `#sha256=` part pins the exact files: Cloud Nine refuses anything else.

## What's in it
- `patches/`: Cloud Nine's three changes to Octo-Fiesta v0.11 (offered upstream:
  [#371](https://github.com/V1ck3s/octo-fiesta/pull/371), [#372](https://github.com/V1ck3s/octo-fiesta/pull/372),
  [#373](https://github.com/V1ck3s/octo-fiesta/pull/373)).
- `build.sh`: builds a self-contained Linux (musl) program for x64 or arm64; `run` starts it.
- `.github/workflows/release.yml`: a `v*` tag builds both, tests one, and publishes the release with its line.

Licence: GPL-3.0 (same as Octo-Fiesta).
