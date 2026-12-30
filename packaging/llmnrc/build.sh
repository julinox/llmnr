#!/bin/bash
set -euo pipefail

PKG=llmnrc
VERSION=1.0.0
ARCH=amd64

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
HERE="$(cd "$(dirname "$0")" && pwd)"
BUILD="$HERE/build"
trap 'rm -rf "$BUILD"' EXIT
PKGROOT="$BUILD/pkg"
DIST="$ROOT/dist"
OUT="$DIST/${PKG}_${VERSION}_${ARCH}.deb"
LIBDIR="$PKGROOT/usr/lib/x86_64-linux-gnu"

[ -f "$ROOT/client/libnss_llmnr.so.2.1" ] || { echo "Missing client/libnss_llmnr.so.2.1"; exit 1; }

rm -rf "$BUILD"
mkdir -p "$PKGROOT/DEBIAN" "$LIBDIR"
cp -a "$HERE/DEBIAN/." "$PKGROOT/DEBIAN/"
install -m 644 "$ROOT/client/libnss_llmnr.so.2.1" "$LIBDIR/libnss_llmnr.so.2.1"
ln -sf libnss_llmnr.so.2.1 "$LIBDIR/libnss_llmnr.so.2"

mkdir -p "$DIST"
dpkg-deb --root-owner-group --build "$PKGROOT" "$OUT"
echo "OK: $OUT"
