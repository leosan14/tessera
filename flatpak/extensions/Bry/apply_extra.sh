#!/bin/sh
# Bry Assinatura Digital no Navegador, the program behind the Bry browser
# extension.
#
# Runs offline at install time, in the extension's extra/ folder, after
# Flatpak has downloaded the vendor's package and checked its sha256. Only
# the program is taken: not its native messaging manifests, which name
# /usr/bin, nor its udev rules (fingerprint readers).
set -eu
export LC_ALL=C

log() { echo "Bry apply_extra: $*" >&2; }

unpack_deb() { # deb dest
    mkdir -p "$2"
    bsdtar -xOf "$1" 'data.tar*' | bsdtar --no-same-owner -xf - -C "$2"
}

unpack_deb bry.deb deb
[ -f deb/usr/bin/BryNativeModule ] || { log "the program is not in the package"; exit 1; }
mv deb/usr/bin/BryNativeModule .
rm -rf deb bry.deb
chmod 755 BryNativeModule
test -x BryNativeModule
