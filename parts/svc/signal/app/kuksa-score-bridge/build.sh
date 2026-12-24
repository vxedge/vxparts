#!/usr/bin/env bash
# Builds the KUKSA databroker with its S-CORE mw::com provider and the S-CORE cabin app from pinned
# sources, then an image of both: localhost/vxedge/kuksa-score-bridge:0.1.0. Publishes nothing.
#
#   ./build.sh WORK_DIR
#
# Needs git, curl, podman, a Rust toolchain and a C++ compiler; Bazel is downloaded and checked here. Takes
# about 10 minutes on 12 cores and 12 GB in WORK_DIR, which is kept. Finished binaries there are reused.
set -euo pipefail
W=$(mkdir -p "$1" && cd "$1" && pwd); here=$(cd "$(dirname "$0")" && pwd)
JOBS=${JOBS:-16}

DATABROKER=23914e2bb81fea9168aaad132c1895ba749cfb4a   # kuksa-databroker 0.7.2
PROTO=28bf76ae57085dad425eedd95bc7bd442e1314a7        # its proto submodule
INCUBATION=94a9952bbb723649ff10beb0350e420a5d144611   # kuksa-incubation, mw-com-provider of PR #40
COMMUNICATION=e4fba937dbd9882455b42da53c331221581138e2  # S-CORE communication v0.7.0, as S-CORE 1.0.0 pins
BASELIBS=dfbcb205b5846c63fc451c73576934118c26a9f5     # S-CORE baselibs v0.2.21
BAZEL=8.8.2
BAZEL_SHA256=bf463ba0f5f782e8fe31071bd2b821c2f6a27f03e5bb62f0879e88cbf3656e04  # its published .sha256

BASE=docker.io/library/ubuntu:26.04@sha256:59ece4bf6b7ecc5850550e13c2703fd252715fa4b0108bddb402651f68274c4c  # not older than the build host: its libstdc++ is used

compile() {
fetch() { # DIR URL COMMIT
  rm -rf "$1"; git init -q "$1"; git -C "$1" fetch -q --depth 1 "$2" "$3"; git -C "$1" checkout -q FETCH_HEAD
  test "$(git -C "$1" rev-parse HEAD)" = "$3"; rm -rf "$1/.git"; }

cd "$W"
fetch kuksa-databroker https://github.com/eclipse-kuksa/kuksa-databroker "$DATABROKER"
fetch kuksa-databroker/proto https://github.com/eclipse-kuksa/kuksa-proto "$PROTO"
fetch incubation https://github.com/eclipse-kuksa/kuksa-incubation "$INCUBATION"
cp -r incubation/mw-com-provider/. kuksa-databroker/; rm -rf incubation
fetch communication https://github.com/eclipse-score/communication "$COMMUNICATION"
fetch baselibs https://github.com/eclipse-score/baselibs "$BASELIBS"

# The S-CORE example the bridge's build expects, which no communication release contains.
mkdir -p communication/score/mw/com/example
cp -r "$here/score-example" communication/score/mw/com/example/vehicle-dynamics-example

mkdir -p bin; b=bin/bazel-$BAZEL-linux-x86_64
[ -x "$b" ] || { curl -fsSL -o "$b" "https://github.com/bazelbuild/bazel/releases/download/$BAZEL/bazel-$BAZEL-linux-x86_64"
  echo "$BAZEL_SHA256  $b" | sha256sum -c --quiet; chmod +x "$b"; }
BZ=("$W/$b" --output_user_root="$W/bz")
(cd communication && "${BZ[@]}" build -c opt --jobs="$JOBS" //score/mw/com/example/vehicle-dynamics-example/...)
BB=$(cd communication && "${BZ[@]}" info -c opt bazel-bin 2>/dev/null)
export SCORE_COM_BAZEL_BIN=$BB SCORE_COM_LINK_PARAMS=$BB/score/mw/com/example/vehicle-dynamics-example/vehicle-dynamics-example-0.params
export CARGO_TARGET_DIR=$W/target

cd kuksa-databroker
grep -q '"databroker-mw-com"' Cargo.toml || sed -i '0,/members\s*=\s*\[/s//&\n  "mw_com_provider",\n  "databroker-mw-com",/' Cargo.toml
patch -p1 < "$here/0001-wait-for-the-receive-handler.patch"
patch -p1 < "$here/0002-cabin-climate-service.patch"
cargo test -p mw_com_provider
cargo build --release -p databroker-mw-com
mkdir -p "$W/out.part"; cp "$CARGO_TARGET_DIR/release/databroker-mw-com" LICENSE "$W/out.part/"
cp "$BB/score/mw/com/example/vehicle-dynamics-example/cabin-app" "$W/out.part/"
mv "$W/out.part" "$W/out"
}
[ -d "$W/out" ] || compile

cp "$here"/config/*.json "$here/start.sh" "$W/out/"
podman build -t localhost/vxedge/kuksa-score-bridge:0.1.0 -f - "$W/out" <<EOF
FROM $BASE
RUN apt-get update && apt-get install -y --no-install-recommends libstdc++6 && rm -rf /var/lib/apt/lists/*
COPY . /opt/bridge/
RUN chmod 0755 /opt/bridge/start.sh /opt/bridge/databroker-mw-com /opt/bridge/cabin-app \\
 && ! ldd /opt/bridge/databroker-mw-com /opt/bridge/cabin-app | grep 'not found'
EXPOSE 55555
ENTRYPOINT ["/opt/bridge/start.sh"]
EOF
