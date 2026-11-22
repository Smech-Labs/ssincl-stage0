#!/bin/bash
# SSINCL stage0 seed (plan v0.3 §7.3, D7): pinned Alpine minirootfs + build
# tools via apk. Not Fedora. Verified against Alpine's release signature.
set -euo pipefail
BASE=/home/smech/ssincl/stage0
SEED=$BASE/seed
ROOT=$SEED/rootfs
DL=$SEED/download
MIRROR=https://dl-cdn.alpinelinux.org/alpine/latest-stable/releases/x86_64
mkdir -p "$DL"
cd "$DL"
curl -fsS --retry 3 -o latest-releases.yaml "$MIRROR/latest-releases.yaml"
FILE=$(python3 - <<'EOF'
import re
t = open("latest-releases.yaml").read()
for block in t.split("\n-"):
    if "flavor: alpine-minirootfs" in block:
        print(re.search(r"file: (\S+)", block).group(1)); break
EOF
)
SHA=$(python3 - "$FILE" <<'EOF'
import re, sys
t = open("latest-releases.yaml").read()
for block in t.split("\n-"):
    if "file: " + sys.argv[1] in block:
        print(re.search(r"sha256: (\S+)", block).group(1)); break
EOF
)
echo "minirootfs: $FILE"
[ -f "$FILE" ] || curl -fsS --retry 3 -o "$FILE" "$MIRROR/$FILE"
curl -fsS --retry 3 -o "$FILE.asc" "$MIRROR/$FILE.asc"
curl -fsS --retry 3 -o ncopa.asc https://alpinelinux.org/keys/ncopa.asc
echo "$SHA  $FILE" | sha256sum -c -
G=$(mktemp -d); chmod 700 "$G"
gpg --homedir "$G" --quiet --import ncopa.asc
gpg --homedir "$G" --verify "$FILE.asc" "$FILE"
rm -rf "$G"

rm -rf "$ROOT"; mkdir -p "$ROOT"
tar -xzf "$FILE" -C "$ROOT"
# Resolvers for apk only (never the host's file); emptied again below.
printf 'nameserver 2606:4700:4700::1111\nnameserver 1.1.1.1\nnameserver 9.9.9.9\n' > "$ROOT/etc/resolv.conf"
# Tools crosstool-NG and the stage0 builds need (GNU userland, not busybox).
bwrap --bind "$ROOT" / --dev /dev --proc /proc --tmpfs /tmp \
  /sbin/apk add --no-cache --quiet \
  build-base bash coreutils findutils diffutils grep sed gawk which file patch \
  bison flex texinfo help2man m4 python3 perl bc pkgconf \
  tar gzip bzip2 xz zstd unzip rsync curl \
  ncurses-dev libtool autoconf automake gettext-dev linux-headers
: > "$ROOT/etc/resolv.conf"
mkdir -p "$ROOT/opt/ssincl-cross" "$ROOT/sysroot" "$ROOT/sources" "$ROOT/build" "$ROOT/out"

echo "$FILE $SHA" > "$SEED/seed.release"
bwrap --ro-bind "$ROOT" / --dev /dev --proc /proc /sbin/apk info -v 2>/dev/null | sort > "$SEED/seed.packages"
( cd "$ROOT" && find . -xdev \( -type f -o -type l \) -print0 | sort -z | xargs -0 sha256sum 2>/dev/null ) > "$SEED/seed.inventory" || true
( cat "$SEED/seed.release" "$SEED/seed.packages" "$SEED/seed.inventory" ) | sha256sum | cut -d' ' -f1 > "$SEED/seed.sha256"
chown -R smech:smech "$SEED"
echo "seed: $(cat "$SEED/seed.release")"
echo "packages: $(wc -l < "$SEED/seed.packages")  files: $(wc -l < "$SEED/seed.inventory")  size: $(du -sh "$ROOT" | cut -f1)"
echo "seed sha256: $(cat "$SEED/seed.sha256")"
