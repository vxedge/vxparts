# hpc/ad/middleware/score-platform — `VXEQP-HADS-MFQX`

The Eclipse S-CORE platform, as S-CORE releases it: the launch manager, the datarouter, the config
and crypto daemons, the platform info service, and the OpenSOVD gateway and classic diagnostic
adapter, with S-CORE's own showcases to check them.

## What it is

- The two Linux x86_64 archives of the
  [S-CORE v1.0.0-pre](https://github.com/eclipse-score/reference_integration/releases/tag/v1.0.0-pre)
  release, unpacked unmodified onto the Debian 12 base that S-CORE's CI also runs them on. Each
  download is checked against a sha256 in the Containerfile. Nothing is compiled.
- Platform and showcases are separate image layers, as in upstream's image model: the showcases
  check the platform and bring no copy of it.
- `score-run`, the entry point, starts upstream's binaries with upstream's configuration.

## What it is not

- Not a production release. v1.0.0-pre is a pre-release; the part moves to 1.0.0 when it is out.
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
An `--internal` network with a default route added works. `zone/linux/app/cda-ecu-sim` is an ECU
for it to find.

## Verified 2026-12-12

- `score-run check`: 28 of 28 showcases pass, rootless, with no added capability.
- `score-run diagnostics` with `cda-ecu-sim`: SOVD requests read the VIN, live data and the fault
  memory of a simulated ECU, through the gateway, the adapter, DoIP and UDS.

## Licences

S-CORE is Apache-2.0. Its binaries link third-party packages under other terms: upstream's SPDX
SBOM is in the image at `/usr/share/doc/score/sbom.spdx.json`, beside `LICENSE` and `NOTICE`. It
lists 422 packages, 19 of them with no licence stated (`NOASSERTION`) and one under MPL-2.0. Review
those before this part is published.

## Build

```sh
VXPARTS_NO_PUSH=1 ./scripts/publish/publish-container.sh parts/hpc/ad/middleware/score-platform 0.1.0
```

Not published yet.
