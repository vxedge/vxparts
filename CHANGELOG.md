# Changelog

All notable changes to this project will be documented in this file. Format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning follows SemVer
([VERSIONING](https://github.com/vxedge/docs/blob/main/VERSIONING.md)).

## [Unreleased]

### Added

- `hpc/ad/middleware/score-platform`: the Eclipse S-CORE 1.0.0 platform and showcases, from the official
  release archives, with the OpenSOVD gateway and classic diagnostic adapter they carry.
  `DOIP_DEVICE` sets the route `score-run diagnostics` needs to find ECUs on a network without a default route.
- `zone/linux/app/cda-ecu-sim`: OpenSOVD's ECU simulator (UDS over DoIP), from the commit S-CORE pins.
- `svc/signal/app/kuksa-score-bridge`, recipe only: KUKSA Databroker 0.7.2 with its S-CORE `mw::com` provider, and an
  S-CORE cabin app that publishes speed and owns the driver's temperature setpoint.

### Changed

- `agent/probe/app/vxprobe` and `agent/load/app/vxtraffic` package the vxagents v0.3.0 release (they were on v0.2.0 and
  v0.2.3), and `gw/ran/os/ueransim` bundles its `vxprobe` (it was v0.2.3). Flags, series and output are unchanged from
  v0.2.3; the release has the `serde_json` fixes for RUSTSEC-2026-0649, -0650 and -0659. Published as
  `ghcr.io/vxedge/parts/agent/probe/app/vxprobe:0.3.0`, `sha256:f0953d5bbf15f9f36cc6f93d1768ad07445386332a4483228bf8e0f434bea13a`;
  `ghcr.io/vxedge/parts/agent/load/app/vxtraffic:0.3.0`, `sha256:398cc89146148daac1ee28ebb7d494fdb6ca96f5dbb9ef4d583a3c70a71d312d`;
  and `ghcr.io/vxedge/parts/gw/ran/os/ueransim:0.1.1`, `sha256:c607a999822289cb01113a12a5d8a3ce0e4f226eb56a365dc92b003ceeeccbe8`,
  which has not been run against a 5G core yet.
- `svc/ota/app/vxota` packages the vxota v0.1.2 release (it was v0.1.1): `--version` names the build profile, and
  `tokio` has the fix for RUSTSEC-2026-0386. Key and metadata formats are unchanged. Its stage script is
  `stage-release.sh`, the name CI runs before a build check. Published as `ghcr.io/vxedge/parts/svc/ota/app/vxota:0.1.2`,
  `sha256:f1f69d7f69e475a6002d1de7d18f44b0bd08253d2b1da74bdd2d04f0630691af`.
- `hpc/ad/middleware/score-com` builds Eclipse S-CORE communication v0.7.0 (it was v0.6.0), the version S-CORE 1.0.0
  carries. The devcontainer image it pins is unchanged. Published as
  `ghcr.io/vxedge/parts/hpc/ad/middleware/score-com:0.2.0`,
  `sha256:6f85bc08885a57b309db43c4f3c28b046abc8067630e03e6bb257b1c9a5d9d25`; its latency sweep has not been run yet.
- `zone/zephyr/firmware/probe-mps2` and `zone/zephyr/stack/probe-bundle` build Zephyr v4.5.1 (they were on v4.5.0),
  upstream's bugfix release, which lists security fixes whose details are still under embargo. The CMSIS modules
  and the SDK are unchanged. Not published: the published images still have v4.5.0.
- The publish workflow lists `vxprobe`, `vxtraffic` and `vxota`. Publishing stays manual.
- `zone/aaos/stack/cuttlefish-auto` is verified on `cuttlefish-base` 1.60.2. `stop.sh` names the guest's group to `cvd`,
  which refuses to choose when the host knows several; before, the guest stayed up. It now needs `python3`.
- `hpc/ad/app/executorch-perception` pins `filelock` 4.3.3 (it was 4.2.9), which has the fixes for 30 published
  advisories. No other package changes, and the exported models keep their sha256. Not published: 0.1.0 still
  carries 4.2.9.
- `svc/signal/app/vxvhal` packages the vxvhal 0.3.1 release (it was 0.1.1): a property mapped to several areas
  reaches AAOS as one configuration, and the default mapping adds the driver's temperature setpoint, read and
  write. **Breaking:** the image's settings are `KUKSA_ANDROID_VHAL_*`, as vxvhal renamed them in 0.3.0; the old
  `VXVHAL_*` names are ignored. Published as `ghcr.io/vxedge/parts/svc/signal/app/vxvhal:0.3.1`,
  `sha256:805ff41909ad72ba7b3c60131b762b1ee545a9abd1e1eaa0b87f99401ae41f0f`.
- `svc/signal/app/kuksa-databroker` now pins Eclipse Kuksa Databroker 0.7.2 by its multi-architecture
  OCI index digest (`sha256:27a134f15e3caf79156c72434123babb26e9b80bd5423434c85061d074f74658`), updates
  its version metadata, and carries the upstream CycloneDX 1.4 SBOM (319 components). The full `exp-015`
  campaign has not run on 0.7.2 (`vxperiments#105`).
- `veh/car/config/reference-sedan-6zone` and the `hpc/cockpit/app/qt-cluster` example pin Databroker 0.7.2 (they
  were on 0.7.1). Not published: the six-zone artifact `0.1.0` still carries 0.7.1.
- `README.md`: most parts are public and pull anonymously; a part without a public package is built from its
  recipe.
- Licence record corrected for `zone/agl/stack/ivi-demo-qt`: it named Apache-2.0, GPL-2.0 and LGPL-3.0 for the
  whole image. `part.yaml`, its README and `NOTICE` now follow AGL's licence manifest, which also lists GPL-3.0
  packages, Qt modules with no LGPL option, vendor firmware and one `Proprietary` package. Nothing is republished.
- vxedge is described as a virtual vehicle with environmental parity, for packaged, measured SDV experiments;
  5G slicing is one family of its measured cases. `README.md` and the `CITATION.cff` title use the
  wording registered in `docs/FACTS.md` (`project.summary`, `project.description`). No identifier, API or
  result changes.
- `hpc/sim/app/carla-server` is not republished: a vehicle runs `docker.io/carlasim/carla` by digest, with
  CARLA's `-RenderOffScreen` passed through `run.args`. The recipe's `CARLA_HEADLESS=1` is gone: CARLA reads
  no such variable. It leaves the publish workflow's choices.
- `gw/nos/os/sonic-vs` stays private, and its README shows how to fetch a current Azure build and what to
  record with it.
- Licence records corrected. CARLA 0.9.15's assets are CC BY 4.0, not CC-BY-NC: its README and the content
  release it pins say so. `NOTICE`, `parts/README.md` and `carla-server` now declare
  `MIT AND CC-BY-4.0` and name the Unreal Engine EULA. `gw/nos/os/sonic-vs` no longer says `ThirdPartyLicenses.txt`
  covers the image: it lists a few script imports, while the image bundles Debian, Linux and SONiC components
  under their own terms. It also records that Azure build 1182664 is no longer downloadable.
- `hpc/ad/middleware/ros2-humble` and `carla-client` record their 0.1.0 digests (published 2026-07-28), which
  `ad-baseline` pins.
- `agent/load/app/dds-perf`, `agent/load/app/someip-samples` and `svc/signal/app/kuksa-can-provider` record a run
  across a vehicle's gateway, between two container devices of one slice, in their READMEs.
- `gw/5gc/os/open5gs` and `gw/ran/os/ueransim` are published. The RAN part bundles the vxagents v0.2.3
  release `vxprobe`, staged by `stage-release.sh` after the tarball's sha256 is checked (it was built from a
  sibling checkout before), and its build checks the UERANSIM clone against the pinned commit.
  - `gw/5gc/os/open5gs:0.1.0`, `sha256:dfad2271a85c7147669ed5a98cc4c61b113a915d95050ddbcfe25bdea55ac97d`
  - `gw/ran/os/ueransim:0.1.0`, `sha256:39393bb1982f57f4c3b14ff743baea810868b089d7ceda633b85026817fe066a`
- `agent/load/app/vxtraffic` packages the vxagents v0.2.3 release (commit `5e97e9f`, x86_64 tarball sha256
  `d416481e…`): vxtraffic prints its summary when vxedged stops it with SIGTERM at cooldown, so a campaign's
  traffic log records the achieved rate, and `--version` names the build profile. Published as
  `agent/load/app/vxtraffic:0.2.3`, `sha256:dc1063fbfcb648b4f3afb9ff10a6eb86aaf23b9e02c0594f039cd798ab57ff35`.
- `zone/linux/stack/probe-bundle` declares a PCI-capable guest, `virtio-pci: "true"` (published as
  `org.vxedge.virtio-pci`): its kernel drives virtio-net on a PCI bus, so vxedge's `qemu-microvm` accepts
  `qemu.transport: pci` with it. 0.1.2 carries the 0.1.0 payload unchanged, restamped with
  `scripts/restamp-meta.sh`: `sha256:7d7f0c0c2d5c70f94661d67f5221b16093591aa01144a4d4dc2d99572a1e53b0`.
- The six probe guests declare the UDP reflector they already run: `reflector: udp/9800` in each part.yaml,
  published as `org.vxedge.reflector`, so vxedge can take a VM running one as a measurement target. Each moves to
  0.1.1 with its 0.1.0 payload unchanged; only `meta.json` and the manifest gain the key.
  `scripts/restamp-meta.sh` does this: it pulls a part by digest, checks every file against its recorded sha256 and
  replaces only the `org.vxedge.*` keys.
  - `zone/linux/stack/probe-bundle:0.1.1`, `sha256:dce921197fa93f7a6bd306b1748b93785e329e443504bd2113a98ccfad52c5e6`
  - `zone/linux/stack/probe-bundle-aarch64:0.1.1`, `sha256:bfe13a9628689618a0a3203bb0ad4db854012e205228692663d58fb877857276`
  - `zone/freertos/stack/probe-bundle:0.1.1`, `sha256:5c1a314c658c2e1ebdb71761c1d0aecdb2d8ae0ae792840b77964c7ec0fa6e0d`
  - `zone/zephyr/stack/probe-bundle:0.1.1`, `sha256:f613afb32a87a9fc78b455ad2f15ed4b168c755b5acdaae2c14736ebc558e34d`
  - `zone/freertos/firmware/probe-mps2:0.1.1`, `sha256:ca728131ca8a2d0b0f6253c258c91abdb47d9666926e79474b01907571dd4a9f`
  - `zone/zephyr/firmware/probe-mps2:0.1.1`, `sha256:3114361b2c184d5a0f58512147135007178e6f131d5def5fdf344dd77eb54156`
- `agent/probe/app/vxprobe` and `agent/load/app/vxtraffic` package the vxagents v0.2.0 release (commit `60ba555`,
  x86_64 tarball sha256 `55b4bf3b…`): vxprobe adds a cumulative RTT histogram (`vxprobe_rtt_seconds_bucket`,
  `_sum`, `_count`); its existing series and summary are unchanged. Both parts move to 0.2.0, published as
  `agent/probe/app/vxprobe:0.2.0` (`sha256:860dc44caff3553f19e932ec7af181ca0f265340abb0c0f1e722794a3468bfd1`) and
  `agent/load/app/vxtraffic:0.2.0` (`sha256:77956df1c4a4781d513a3d4e388fe91147bf5bc460aac59419da605370d81858`).
- `agent/probe/app/vxprobe`: its stage script is `stage-release.sh`, the name CI runs before a build check, so CI now
  builds the part instead of failing on an unstaged binary.
- `schema/taxonomy.yaml`: the `zone` class drops a subtype no part uses. No part number changes. The
  class-scoped example in `PART-NUMBERING.md` and `vxpn.py` is now `hpc/zephyr`; `AGENTS.md`, `README.md`,
  `NOTICE` and part READMEs name only shipped guest images.
- `zone/aaos/stack/cuttlefish-auto`: `attach.yaml` runs `sh start.sh`, `sh status.sh` and `sh stop.sh`, so the
  adapter starts after travelling in a package, which keeps no execute bit.
- The publish workflow runs a part's `stage-*.sh` before it builds, and fails if staging fails, so a part that
  packages a release binary, such as `zone/linux/middleware/vxcangw`, publishes from CI. `vxcangw` is on its list.

### Added

- `zone/linux/middleware/vxcangw` (VXEXZ-ZLNX-M4X0): the CAN FD gateway vxedge starts on a zone controller for
  each entry of a vehicle's `gateways`, and the test ECU `vxcangw echo`. Packages the vxagents v0.3.0 release
  (commit `b05bfa0`), whose tarball `stage-release.sh` verifies by its sha256.

- `zone/agl/stack/ivi-demo-qt`: an Automotive Grade Linux 22.0.1 (Vimba) zone guest for arm64, AGL's own
  `agl-ivi-demo-qt` build for `qemuarm64`. Recipe-only: `build.sh` fetches the kernel and root filesystem from AGL's
  release server, checks them against `SHA256SUMS` and lays out a root-disk bundle for `backend: qemu-microvm`
  (vxedge 0.35.0 or later).
  The zone subtype `agl` is new.
- `hpc/ad/app/executorch-perception`: ExecuTorch 1.6.0 on XNNPACK with `vxet`, which runs MobileNetV2 or ResNet18
  (fp32, random weights, exported at build time and checked by sha256) at a fixed frame rate. It serves
  inference-latency quantiles, frames and deadline misses on `/metrics`. Every Python package is pinned by hash,
  from CPU wheels only. Published as `hpc/ad/app/executorch-perception:0.1.0`,
  `sha256:ab1ff2797076cc2b339b14492094c821affe73b9459acf4f8fa43a64e11e6f9d`.
- `agent/load/app/membw`: `vxmembw`, a memory-bandwidth load. N worker processes copy buffers much larger than the
  last-level cache in a loop, and the copy rate is served on `/metrics`, so an experiment can declare memory
  contention as a device. numpy is pinned by hash. Published as `agent/load/app/membw:0.1.0`,
  `sha256:bc7c29f272b200f6a60b967d0617262364a5bf9f2e8ad1ff422215789f5869ab`.
- `svc/signal/app/kuksa-v2-client`: `kv2`, a `kuksa.val.v2` test client that prints one JSON line per event,
  built on the v2 stubs `kuksa-client` 0.6.0 ships, with every Python package pinned by hash. It moved here
  from vxperiments' exp-015 and exp-017, where it was a local image. Published as
  `svc/signal/app/kuksa-v2-client:0.1.0`, `sha256:aed1c8d13ff7a421d3bd0907956cf1934b954bc0698fef8a84daa1e0dc890aaa`.
- `parts/agent/time/app/linuxptp`: linuxptp 4.2 (Debian trixie's 4.2-1 package) with linuxptp's IEEE 802.1AS
  profile, for vxedge's `network.time_sync`. `gPTP.cfg` is written into the image from the package's own copy, with
  `neighborPropDelayThresh` raised from 800 to 100000 ns, since software timestamps on a veth put the peer delay
  close to 800 ns; the build checks that this is the only change. The `gptp` entrypoint runs a grandmaster
  (`gateway`, one master port per interface, `priority1 100`), a follower that runs free and only measures
  (`follower`), or `hold`, which waits so a privileged runner can start the grandmaster from the image in the
  bridge's network namespace. `schema/taxonomy.yaml` adds the `agent` subtype `time` (`TIM`) for it.
  Published as `agent/time/app/linuxptp:0.1.0`,
  `sha256:cc81350e76480ee37237abcc78f42871d97c71ed1cd35e431a02924a521cc94b`.

- `hpc/ad/middleware/score-com`: Eclipse S-CORE communication v0.6.0 (`mw::com`, the LoLa shared-memory
  binding, commit `c5efd74`), built from source with Bazel in the devcontainer image that release pins, with
  `vxlola`, this part's tool that measures one-way event latency between two processes for payloads up to
  1 MiB. Published as `hpc/ad/middleware/score-com:0.1.0`,
  `sha256:6155f2f8b1106e865568e322115d3d6ecf1581953a419822b6d623976b415674`.
- `parts/agent/load/app/someip-samples`: COVESA vsomeip 3.8.0 (commit `f1518b3`) and its four example
  applications, built from source on a base image pinned by digest. It puts SOME/IP traffic on a network: service
  discovery, request and response, and event notification. The `someip` entrypoint writes the node's address into
  upstream's sample configuration and adds the multicast route vsomeip needs, which takes `NET_ADMIN`. In a smoke
  test between two containers, both pairs of examples exchanged messages after service discovery. The examples
  measure nothing themselves. A run across a gateway slice is not verified yet.
  Published as `ghcr.io/vxedge/parts/agent/load/app/someip-samples:0.1.0`,
  `sha256:9bfc942ecc88d5eee852b6209abc25989b10ed0ae0879973bfe9cf8f06f47d50`.

- `parts/agent/load/app/dds-perf`: `ddsperf`, Eclipse Cyclone DDS's load and latency tool, built from source at
  the 11.1.0 release (commit `179ae6f`) on a base image pinned by digest. It puts DDS traffic (RTPS over UDP) on a
  network and reports throughput, loss and round-trip latency. In a smoke test in one pod, `ping` against `pong`
  reported latency percentiles and `pub` against `sub` delivered 1 kS/s of 1024-byte samples with none lost. A run
  across a gateway slice is not verified yet.
  Published as `ghcr.io/vxedge/parts/agent/load/app/dds-perf:0.1.0`,
  `sha256:fb4dd05b876ae028fdae662443b269b92a4bedb2ff9ed70520f1a5351a4cc363`.

- `parts/svc/signal/app/kuksa-can-provider`: Eclipse Kuksa's CAN provider 0.5.1, a thin relabel pinned by
  digest (amd64, arm64). It decodes CAN frames with a DBC file, maps them to VSS paths and publishes them to
  `svc/signal/app/kuksa-databroker`. It reads a SocketCAN interface, or replays the sample trace in the upstream
  image with no CAN interface. In a smoke test beside the databroker 0.7.1 it found its 34 mapped VSS
  entries registered and set values from the replayed trace.
  Published as `ghcr.io/vxedge/parts/svc/signal/app/kuksa-can-provider:0.1.0`,
  `sha256:23b4aee64c14e49f52d50a0430fe5c8a9ac9709b44abbdadcfba7b7ab9e7698d`.

- `parts/zone/freertos/firmware/probe-mps2`: FreeRTOS firmware for vxedge's `qemu-mcu` backend on QEMU's
  `mps2-an385` (Cortex-M3) with its LAN9118 NIC, the first `firmware`-layer part. It runs FreeRTOS-Kernel V11.2.0
  (`ARM_CM3`) and FreeRTOS-Plus-TCP V4.4.2 with its `MPS2_AN385` interface, plus a fix to that interface's RX FIFO
  read (`patches/`). It takes `vx.ip` and `vx.node` from the semihosting command line and echoes UDP :9800. It
  answered 80/80 vxprobe probes at four payload sizes. The build is reproducible: Debian pinned by digest, apt from
  a fixed snapshot, both FreeRTOS repositories at pinned commits, and the demo's board files checked by sha256.
  Published as `zone/freertos/firmware/probe-mps2:0.1.0`, `sha256:6fb60c11acf8585941ded39195a033541e7e3556c4ebaf0124e74d6f14adc8b6`.
- `parts/zone/zephyr/firmware/probe-mps2`: Zephyr v4.5.0 firmware for `qemu-mcu` on `mps2/an385`, with Zephyr's
  `smsc911x` driver. Same command line and payload; it answered 80/80 vxprobe probes. Reproducible: Debian trixie
  pinned by digest, apt from a fixed snapshot, Zephyr and its two CMSIS modules at pinned commits. Published as
  `zone/zephyr/firmware/probe-mps2:0.1.0`, `sha256:b07ecf8206c918fa9f5e02f99aa003d40dc06fb6b42b14b992cee884b8227e08`.
- `scripts/publish/publish-firmware.sh`: pushes a `firmware.elf` and `meta.json` bundle with ORAS, refusing a
  `meta.json` that names no `org.vxedge.machine`, and checks the pull round-trip.
- `parts/zone/freertos/stack/probe-bundle`: a FreeRTOS probe guest for `qemu-microvm`, a 32-bit Multiboot ELF.
  It runs FreeRTOS-Kernel V11.2.0 (IA32 port) and FreeRTOS-Plus-TCP V4.4.2, with a polled virtio-mmio v2
  network interface. It takes `vx.ip` and `vx.node` from the command line and echoes UDP :9800. It answered
  20/20 vxprobe probes under microvm. The build is reproducible: Debian pinned by digest, apt from a fixed
  snapshot, and both FreeRTOS repositories at pinned commits. Published as
  `zone/freertos/stack/probe-bundle:0.1.0`, `sha256:78edb6cc4fe7f8a477e581d9389d672ab0e60e028a81dc458b88872d70bb7d3b`.
- `parts/hpc/cockpit/app/qt-cluster`: a Qt Quick (QML) instrument cluster on the vehicle's Kuksa signal plane,
  rendered offscreen. It subscribes over `kuksa.val.v2` to speed, gear and battery charge, and serves
  `/state.json` (the values as QML holds them) and `/screenshot.png` on `:8080`. PySide6 6.10.1 and
  kuksa-client 0.6.0, pinned by hash, on `python:3.12-slim` pinned by digest. Published as
  `hpc/cockpit/app/qt-cluster:0.1.0`, `sha256:18b20b3696062f8a31ed96588c5db991382fdd5206c3e86eb65348cbd7589530`.
- `parts/agent/load/app/vxtraffic`: the traffic generator an experiment runs as competing load, `vxtraffic` from
  the vxagents v0.1.1 release (x86_64 GNU build, tarball sha256 verified) on `debian:bookworm-slim` pinned by
  digest. Entrypoint `/vxtraffic`. Published as `ghcr.io/vxedge/parts/agent/load/app/vxtraffic:0.1.1`,
  `sha256:be310378c1f330969072669fb24a991b26c2a991dc02f23c81056c8fc98f2c3c`.
- `parts/agent/load/app/kuksa-perf`: Eclipse Kuksa's `databroker-perf`, built from source at upstream commit
  `aa6fba0` (`--locked`), because the 0.3.2 release's `kuksa.val.v2` provider is aborted by databroker 0.7.1
  and `--operation actuate` is in no release. Builder and runtime images pinned by digest. Entrypoint
  `/app/databroker-perf`. Published as `ghcr.io/vxedge/parts/agent/load/app/kuksa-perf:0.1.0`,
  `sha256:1e894b9d7de05d41059d711871b17ae3023497933ad88f05f29f903000c7ba73`.
- `parts/zone/linux/stack/probe-bundle-aarch64`: the `linux-probe` guest for aarch64, from pinned Ubuntu 26.04
  arm64 packages and a static aarch64 vxprobe, for `qemu-microvm`'s aarch64 path (vxedge #106).
  Reproducible: two builds are byte-identical. Published as
  `ghcr.io/vxedge/parts/zone/linux/stack/probe-bundle-aarch64:0.1.0`,
  `sha256:e7a187368acedbd3a16fc61383ad2b760a6b0c4ac710976b4643be9ec718c187`.
- `parts/zone/aaos/stack/cuttlefish-auto` is now also the `attach` adapter for vxedge 0.9.1 or later
  (`attach.yaml`, `start.sh`, `status.sh`, `stop.sh`, `vhal-proxy-none.sh`), as `vx-reference-sedan-03` runs it:
  10 of 10 vxAPI gate runs on 2026-11-08.
- `parts/svc/signal/app/vxvhal` 0.1.1, packaging the vxvhal 0.1.1 release, which stops on SIGTERM:
  `ghcr.io/vxedge/parts/svc/signal/app/vxvhal:0.1.1`,
  `sha256:41ee94eaa596c59dafc3e934fe3014b0ee8af3084ac1fb4a94d02644b92c744e`.
- `parts/svc/signal/app/vxvhal`: the Vehicle HAL server of an Android Automotive zone, vxvhal from the
  v0.1.0 release (static musl, checksum verified by `stage-release.sh`) with its default mapping, on
  `scratch`. Published as `ghcr.io/vxedge/parts/svc/signal/app/vxvhal:0.1.0`,
  `sha256:313f44bd558be6783287f45fa45c2439d336951e2d65f4ca5c2df63ce6f85423`.
- `parts/agent/probe/app/vxprobe`: the probe reflector payload of a container node, `vxprobe` from the
  vxagents v0.1.1 release with a static busybox for the flow checks. Published as
  `ghcr.io/vxedge/parts/agent/probe/app/vxprobe:0.1.1`,
  `sha256:b3f22650146dcae004589d311fcd8f231bd2e058f8cb50a7d2a766519210fd6d`.
- `parts/svc/ota/app/vxota` published for the first time, now packaging the vxota v0.1.1 release binary
  (checksum verified by `stage.sh`): `ghcr.io/vxedge/parts/svc/ota/app/vxota:0.1.1`,
  `sha256:38dc26f33a08dc0af3085e86caa07eb697559200d52c12e3730a7cd2e78e213d`.
- `parts/svc/ota/config/gate-store`: the OTA artifact store of the reference vehicles and the vxAPI gate,
  one 1 MiB test artifact with its signed metadata (the signing key is not published). Published as
  `ghcr.io/vxedge/parts/svc/ota/config/gate-store:0.1.0`,
  `sha256:8ea595fe8642bfba6809320befd7e9373c6eaba9f72e0ddaf3ae54da90180546`. A vehicle pins it as
  `config.artifacts` once vxedge resolves a published store.
- `parts/zone/aaos/stack/cuttlefish-auto`: an Android Automotive 26Q2 zone guest, recipe-only. It fetches
  AOSP's Cuttlefish build `16644040` (`aosp_cf_x86_64_auto-userdebug`), verifies it against `SHA256SUMS`, and
  installs vxvhal as the host Vehicle HAL server. Not republished; not yet a vxedge zone backend.
- `parts/zone/wasm/app/reflector-capsule`: the first WebAssembly capsule, a UDP reflector for
  `backend: wasm-capsule` zone nodes, with a new `wasm` zone subtype. Published as
  `ghcr.io/vxedge/parts/zone/wasm/app/reflector-capsule:0.1.0`,
  `sha256:4392871714b302e17dc9f81518d4768093bbfbddac6dbc9c10a517a9f286654d`.
- `scripts/publish/publish-wasm.sh`: publishes a capsule with a pull round-trip check.
- `parts/hpc/ad/config/autoware-params`, `parts/hpc/ad/stack/autoware` and the composite
  `parts/hpc/ad/stack/ad-baseline`, published with constituents first. The composite has not been run
  against a CARLA server.
- `parts/veh/car/config/reference-sedan-6zone`, published at `0.1.0`
  (`sha256:1bf1f9c7…89af13`), the six-zone reference vehicle, run live through `vxedge vehicle up`.
- `parts/zone/zephyr/stack/probe-bundle`: a Zephyr v4.5.0 probe guest for qemu-microvm (board
  `qemu_x86`, no MMU), reproducible in a digest-pinned container. Published as
  `ghcr.io/vxedge/parts/zone/zephyr/stack/probe-bundle:0.1.0`,
  `sha256:a50f0cb58ed9b041217cc9cdaba7555089d6c73545fcdebe90ecba250fdfe135`. A probe, not an ECU application.

### Changed

- `zone/wasm/app/reflector-capsule` is a public package. The others stay private until their licence
  terms for binary distribution are settled.

### Removed

- `hpc/sim/stack/sim-baseline`. An OCI index can only reference manifests in its own registry, and
  `carla-server` runs CARLA's image from Docker Hub, so the composite could never be indexed. The
  `carla-server` README shows the vehicle entry to use instead.

## [0.1.0] - 2026-10-29

First public release: recipes, descriptors and publish scripts.

### Added

- `gw/nos/os/sonic-vs`, the SONiC-VS network OS part (2026-08-03), published as
  `ghcr.io/vxedge/parts/gw/nos/os/sonic-vs:202505.1182664`. The image is fetched from the
  upstream Azure Pipelines build 1182664 (branch `202505`) and republished as a single-disk ORAS
  artifact with `scripts/publish/publish-vm-disk.sh`. The pushed layer digest, size and
  `org.vxedge.*` annotations were confirmed against `bundle/meta.json`. Private package. A
  disposable copy booted, and `verify-config-parity.py` loaded the rendered `config_db.json`
  with SONiC's own `config load` and read all four declared fields back unchanged. The image
  bundles third-party licence terms, recorded in `part.yaml` rather than asserted as one SPDX
  identifier.
- Open-source release preparation: `LICENSE` (Apache-2.0), `NOTICE`, rewritten `README.md`.


- Repo scaffolding: `README.md`, `AGENTS.md`, `TASKS.md`, `parts/{zone,hpc,gw,agent,svc}/` +
  `scripts/publish/` directory layout.

- Second part published to GHCR (2026-07-28), and the first container one:
  `ghcr.io/vxedge/parts/hpc/ad/middleware/ros2-humble:0.1.0`,
  `sha256:63d1fc55b689c82420c51217b7915438dc9495656de135069e96ad72bb5d75df`. Private package;
  8 `org.vxedge.*` labels intact. Both publish paths (ORAS artifact and OCI container) are
  now proven against a real registry. `carla-ros-bridge` is pinned to this digest, and a build
  confirmed it resolves the dependency from the registry rather than a local tag.
- `publish-container.sh` reports the pushed manifest digest (`podman push --digestfile`),
  which is the value a dependent part or experiment manifest pins. Reading it back off the
  registry would need a pull token, needless for a private package when the push already
  knows the answer.
- **`schema/taxonomy.yaml`**: classes, subtypes, layers, supplier code and digest width
  extracted out of `vxpn.py` into a single reviewable data file. The script now holds the
  algorithm only. Subtypes became class-scoped in the move, so `hpc/zephyr` is rejected rather
  than silently encoded; `format.name_digest_chars` became a knob rather than a constant.
  Verified: every existing part number is byte-identical after the refactor.
- **`part.yaml` per part**: licence, upstream pin, GPU need, SBOM slot, free-form
  annotations. Replaces scraping `# license:` comments out of Containerfiles. Identity
  (class/subtype/layer/name) is deliberately *not* restatable there; `vxpn.py meta` rejects a
  declaration that tries, since that duplication is what the no-catalog rule exists to stop.
- `vxpn.py meta` (the single resolver every publish script and build recipe now goes through)
  and `vxpn.py lint` (validates each part against the `build:` contract its layer declares).
- Upstream pins moved from Containerfiles into `part.yaml`; the publish script injects them
  as `--build-arg UPSTREAM=<ref>@<digest>`, so recipes carry no version data at all.
- `scripts/sbom.sh`: CycloneDX generation, deliberately non-blocking: no tooling installed
  means no SBOM, a clear message, and exit 0. `org.vxedge.sbom` is emitted only when the file
  really exists, so a missing SBOM can never become a false claim.
- Subtypes for all five classes (2026-07-28). `agent` and `svc` previously had none, so
  `vxprobe`, `vxtraffic`, the `vxota` crates and the `vxtelemetry` crates, all shipped code,
  could not be numbered; nor could Open5GS/UERANSIM, the components behind the H2 result.
  Added `agent`→`probe`/`load`/`collect`, `svc`→`ota`/`telemetry`/`observability`/`signal`,
  `gw`→`5gc`/`ran`/`dp`, `zone`→`mcu`. Existing part numbers are unaffected.
- `scripts/publish/publish-container.sh` and `scripts/publish/publish-files.sh`: the
  container and config-layer publish paths. Both derive the registry ref and the VXPN from the
  part's directory path. The container script refuses an unpinned base image or a missing
  licence declaration.
- Scaffolding for the eight `hpc/{ad,sim}` parts on phase 2's critical path (READMEs +
  Containerfiles; upstream digests still to resolve).
- First part published to GHCR (2026-07-28):
  `ghcr.io/vxedge/parts/zone/linux/stack/probe-bundle:0.1.0`,
  `sha256:33c9c8d8625bd5c6d1f4d3d0c561fdaa930e057fcd1fb24fb3badb402f25429d`. Private package.
  Round-trip byte-identical; `artifactType` and all seven `org.vxedge.*` annotations preserved
  by GHCR, so the registry serves as the catalogue without a `catalog.yaml`.
- `parts/zone/linux/stack/probe-bundle/build.sh`: the `linux-probe` guest bundle recipe,
  copied from `zones-legacy/scripts/build-guest-bundle.sh` and adapted to stamp `org.vxedge.*`
  classification fields into `meta.json`. Verified end to end: the bundle boots under
  `qemu-microvm` when pulled fresh from a registry.

### Changed

- **`carla-ros-bridge` retired, replaced by `carla-client`** (2026-07-28), published as
  `ghcr.io/vxedge/parts/hpc/ad/middleware/carla-client:0.1.0`,
  `sha256:832dedf3...`. Building the original part is what surfaced the problem:
  `carla-simulator/ros-bridge` master has been frozen since 2022-07-22 and requires CARLA
  0.9.13, while the `carla-server` part is pinned to 0.9.15. It built and imported cleanly, which
  is what made it dangerous: a version-mismatched bridge still produces numbers. The
  supported path is `autoware_carla_interface`, which ships inside `autoware_universe` and
  documents exactly 22.04/humble/0.9.15; this part supplies the matching CARLA client.
  The part's VXPN changed with its name: `VXEUS-HADS-M7BO` → `VXECL-HADS-M70H`.

### Fixed

- Initramfs builds are now byte-reproducible. The inherited recipe produced a different
  `initrd.img` sha256 on every run (cpio embeds per-file mtimes; gzip embeds a build
  timestamp), so recorded digests identified a build rather than its inputs, at odds with
  the digest-based reproducibility rule these parts depend on. Now pins mtimes via
  `SOURCE_DATE_EPOCH`, sorts cpio member order, and passes `cpio --reproducible` / `gzip -n`.
  **The same bug remains live in `zones-legacy/scripts/build-guest-bundle.sh`.**
- `build.sh` honours the `KERNEL=` override its own usage comment documented but the
  inherited code ignored (plus a matching `KVER=`, so an overridden kernel can't be
  mislabelled in `meta.json`).
- `scripts/publish/publish-vm-bundle.sh`: ORAS push/pull-verify wrapper for `zone`-class
  bundles: derives manifest annotations from whatever `org.vxedge.*` keys the bundle's
  `meta.json` declares, sets `artifactType: application/vnd.vxedge.part.v1`, and verifies
  the pull round-trip is byte-identical. Validated against a local `registry:2`.

### Known gaps

- Published parts under `ghcr.io/vxedge/parts/` are private for now. The recipes in this
  repository build the same parts locally, and `./scripts/vxpn.py lint` runs without a registry.
- The probe bundle has so far been built only with a stand-in kernel, because
  `/boot/vmlinuz-*` is root-only `0600` on common distributions. Everything else in the
  pipeline is verified.
- `zones-legacy`, the archived predecessor of the zone recipes, is not public.
