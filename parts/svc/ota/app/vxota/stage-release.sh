#!/usr/bin/env bash
# Stage the vxota release binary this part packages into bin/, after verifying the tarball.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
version=0.1.2
want=fea31e4e40538e92bcb75e1455f6b1470a73c4c5d6bb1c5b8c2d73acc099ef5f
tarball=vxota-$version-x86_64-unknown-linux-gnu.tar.gz
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "v$version" --repo vxedge/vxota -p "$tarball" -D "$work"
echo "$want  $work/$tarball" | sha256sum -c -
tar xzf "$work/$tarball" -C "$work"
mkdir -p "$here/bin"
install -m 0755 "$work/vxota-$version-x86_64-unknown-linux-gnu/vxota" "$here/bin/vxota"
echo "staged vxota $version"
