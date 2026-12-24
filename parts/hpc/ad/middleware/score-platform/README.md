# hpc/ad/middleware/score-platform — `VXEQP-HADS-MFQX`

The Eclipse S-CORE platform, as S-CORE releases it: the launch manager, the datarouter, the config
and crypto daemons, the platform info service, and the OpenSOVD gateway and classic diagnostic
adapter, with S-CORE's own showcases to check them.

## What it is

- The two Linux x86_64 archives of the
  [S-CORE 1.0.0](https://github.com/eclipse-score/reference_integration/releases/tag/v1.0.0)
  release, unpacked unmodified onto the Debian 12 base that S-CORE's CI also runs them on. Each
  download is checked against a sha256 in the Containerfile. Nothing is compiled.
- Platform and showcases are separate image layers, as in upstream's image model: the showcases
  check the platform and bring no copy of it.
- `score-run`, the entry point, starts upstream's binaries with upstream's configuration.

## What it is not

- Not a measure of S-CORE on target hardware or a real-time kernel. In a container without extra
  privileges its daemons also log `Setting PCP Priority: ... Invalid argument`, and go on.
- x86_64 only. Upstream also releases aarch64 archives; this part does not use them yet.

## Run

```
score-run check [NAME]   every showcase, or one; the last line is PASSED <count> or FAILED
score-run diagnostics    the OpenSOVD gateway on :7690, in front of the diagnostic adapter
score-run exec CMD...    any command in the image
```

`diagnostics` finds ECUs by a DoIP broadcast to 255.255.255.255, so it needs a route for that
address, and a network that does not translate it. A default Podman bridge does translate it: the
request then comes from the bridge's own address, the ECUs answer there, and they stay `Offline`.
An `--internal` network with a default route added works; so does `DOIP_DEVICE=eth0` with the `NET_ADMIN`
capability, which sets that one route. `zone/linux/app/cda-ecu-sim` is an ECU
for it to find.

## Verified 2026-12-23, on S-CORE 1.0.0

- `score-run check`: 29 of 29 showcases pass, rootless, with no added capability.
- `score-run diagnostics` with `cda-ecu-sim`: SOVD requests read the VIN, live data and the fault
  memory of a simulated ECU, through the gateway, the adapter, DoIP and UDS.

## Licences

Reviewed 2026-12-23, on S-CORE 1.0.0. **Do not publish this image as it is.** The recipe can be
published: S-CORE distributes the binaries, and the recipe only fetches them.

- **LGPL code is linked in.** 14 executables contain a static copy of `libacl` 2.3.1
  (LGPL-2.1-or-later), among them the launch manager and the config, crypto and platform info
  daemons. Distributing them needs the licence text, a notice, and what a recipient needs to relink
  with a changed `libacl`. The release archives bring none of these.
- **Upstream's SBOM is not a complete licence record.** It gives 200 packages S-CORE's default,
  Apache-2.0, because it found no licence. `libacl` is one of them; at least 57 others are MIT, ISC,
  BSD-3-Clause or Zlib only. It also leaves out the diagnostic adapter's own dependencies: of 209
  crates found in that binary, 112 are not listed at that version.
- **Notices are missing.** MIT, BSD and ISC ask for their notices to go with the binaries. The image
  has only S-CORE's `LICENSE` and `NOTICE`, and the SBOM.
- **No other copyleft was found.** The 19 packages with no licence stated are one iceoryx2 fork, MIT
  OR Apache-2.0. The one MPL-2.0 package, `option-ext`, left no symbols in any binary. Every crate
  checked against its own source package has permissive terms.

Upstream works on both: [baselibs#515](https://github.com/eclipse-score/baselibs/pull/515) links
`libacl` dynamically on Linux, and [sbom-tool#46](https://github.com/eclipse-score/sbom-tool/issues/46)
is the wrong default licence. The SBOM is in the image at `/usr/share/doc/score/sbom.spdx.json`.

## Build

```sh
VXPARTS_NO_PUSH=1 ./scripts/publish/publish-container.sh parts/hpc/ad/middleware/score-platform 0.1.0
```

Not published: see Licences.
