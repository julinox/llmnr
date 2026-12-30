#!/bin/bash
set -euo pipefail

PKG=llmnrd
VERSION=1.0.0
ARCH=amd64

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
HERE="$(cd "$(dirname "$0")" && pwd)"
BUILD="$HERE/build"
PKGROOT="$BUILD/pkg"
trap 'rm -rf "$BUILD"' EXIT
DIST="$ROOT/dist"
OUT="$DIST/${PKG}_${VERSION}_${ARCH}.deb"

[ -f "$ROOT/server/llmnrd" ] || { echo "Missing server/llmnrd"; exit 1; }
[ -f "$HERE/llmnrd.service" ] || { echo "Missing llmnrd.service"; exit 1; }

rm -rf "$BUILD"
mkdir -p "$PKGROOT/DEBIAN" "$PKGROOT/usr/sbin" "$PKGROOT/etc/systemd/system" "$PKGROOT/etc/llmnr"
cp -a "$HERE/DEBIAN/." "$PKGROOT/DEBIAN/"
install -m 755 "$ROOT/server/llmnrd" "$PKGROOT/usr/sbin/llmnrd"
install -m 644 "$HERE/llmnrd.service" "$PKGROOT/etc/systemd/system/llmnrd.service"

mkdir -p "$DIST"
dpkg-deb --root-owner-group --build "$PKGROOT" "$OUT"
echo "OK: $OUT"
