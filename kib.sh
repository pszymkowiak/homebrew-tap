#!/bin/sh
# Brings Formula/kib.rb to a release of kib: kib.sh [VERSION] (default the latest one).
# The checksums are those of the release's SHA256SUMS, whose signature is verified first with
# kib's release key (RELEASE_KEY in kib's install.sh). Needs curl and OpenSSL 3.
set -eu
KEY=5IUqq9IwqDeAARtMFGS8f6m3ziIpY1bs0cf8xiEYDzM=
REPO=https://github.com/pszymkowiak/kib
cd "$(dirname "$0")"
die() { echo "kib.sh: $*" >&2; exit 1; }
v=${1:-}
if [ -z "$v" ]; then
  # .../releases/latest leads to .../releases/tag/vX.Y.Z
  v=$(curl -fsSL -o /dev/null -w '%{url_effective}' "$REPO/releases/latest"); v=${v##*/v}
fi
echo "$v" | grep -Eqx '[0-9]+\.[0-9]+\.[0-9]+' || die "'$v' is not a version"
f=Formula/kib.rb
if [ -z "${1:-}" ] && grep -q "/v$v/" $f; then echo "kib $v: up to date"; exit 0; fi

t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
for a in SHA256SUMS SHA256SUMS.sig; do curl -fsSL -o "$t/$a" "$REPO/releases/download/v$v/$a"; done
{ printf '\060\052\060\005\006\003\053\145\160\003\041\000'; printf '%s' "$KEY" | openssl base64 -d -A; } > "$t/key.der"
openssl base64 -d -A < "$t/SHA256SUMS.sig" > "$t/sig"
openssl pkeyutl -verify -pubin -keyform DER -inkey "$t/key.der" -rawin -in "$t/SHA256SUMS" -sigfile "$t/sig" > /dev/null \
  || die "the signature of v$v is not kib's: nothing changed"

cp $f "$t/kib.rb"
for p in darwin-amd64 darwin-arm64 linux-amd64 linux-arm64; do
  s=$(awk -v n="kib-$v-$p.tar.gz" '$2 == n || $2 == "*" n { print $1 }' "$t/SHA256SUMS")
  echo "$s" | grep -Eqx '[0-9a-f]{64}' || die "v$v has no kib-$v-$p.tar.gz"
  # The url of this platform, and the checksum on the line after it.
  sed -e "/-$p\.tar\.gz\"/{" -e "s|/v[0-9.]*/kib-[0-9.]*-$p|/v$v/kib-$v-$p|" -e n -e "s/sha256 \".*\"/sha256 \"$s\"/" -e "}" "$t/kib.rb" > "$t/new"
  [ "$(grep -c "/v$v/kib-$v-$p.tar.gz\"" "$t/new")" = 1 ] && [ "$(grep -c "$s" "$t/new")" = 1 ] || die "$f is not as expected ($p)"
  mv "$t/new" "$t/kib.rb"
done
cat "$t/kib.rb" > $f
echo "kib $v"
