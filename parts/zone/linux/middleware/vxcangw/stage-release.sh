#!/usr/bin/env bash
# Stage the vxagents release binary this part packages into bin/, after verifying the tarball.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
version=0.3.0
# The release tarball's sha256, from its SHA256SUMS, set when v0.3.0 is released.
want=
[ -n "$want" ] || { echo "vxagents v$version is not released yet: set its tarball sha256 here" >&2; exit 1; }
tarball=vxagents-$version-x86_64-unknown-linux-gnu.tar.gz
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "v$version" --repo vxedge/vxagents -p "$tarball" -D "$work"
echo "$want  $work/$tarball" | sha256sum -c -
tar xzf "$work/$tarball" -C "$work"
mkdir -p "$here/bin"
install -m 0755 "$work/vxagents-$version-x86_64-unknown-linux-gnu/vxcangw" "$here/bin/vxcangw"
echo "staged vxcangw $version"
