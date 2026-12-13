#!/usr/bin/env bash
# Stage the vxvhal release binary and its default mapping into bin/, after verifying the tarball.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
version=0.3.1
want=6f4fe402004d0962664a97389634d0baba70a3aa449e6aabf5587e052ebb52fa
name=vxvhal-$version-x86_64-unknown-linux-musl
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "v$version" --repo vxedge/vxvhal -p "$name.tar.gz" -D "$work"
echo "$want  $work/$name.tar.gz" | sha256sum -c -
tar xzf "$work/$name.tar.gz" -C "$work"
mkdir -p "$here/bin"
install -m 0755 "$work/$name/vxvhal" "$here/bin/vxvhal"
install -m 0644 "$work/$name/mappings/default.yaml" "$here/bin/mapping.yaml"
echo "staged vxvhal $version"
