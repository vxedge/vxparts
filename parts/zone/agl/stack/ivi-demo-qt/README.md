# zone/agl/stack/ivi-demo-qt — `VXEC4-ZAGL-STMP`

An Automotive Grade Linux zone guest for arm64: AGL's own Vimba 22.0.1 build of the Qt IVI demo for
`qemuarm64`, pinned by checksum and booted by vxedge from its root disk.

## What it is

- AGL 22.0.1 (Vimba), image `agl-ivi-demo-qt`, machine `qemuarm64`, built by AGL on 2026-10-28. Linux 6.18.52.
  It includes AGL's compositor and Qt home screen, and a Kuksa databroker with its client.
- Recipe-only. `build.sh` fetches the kernel and the compressed ext4 root filesystem from AGL's release server
  by their timestamped names, checks both against `SHA256SUMS`, and lays out a bundle:
  - `vmlinuz`: AGL's kernel `Image`, unchanged;
  - `rootfs.img`: AGL's ext4 image, decompressed and unchanged (its sha256 is pinned too);
  - `meta.json`: `aarch64`, 4 CPUs and 2 GiB, AGL's own QEMU settings.
- AGL publishes no checksums beside these images. `SHA256SUMS` pins the files as downloaded from AGL's release
  server on 2026-11-21.
- A vxedge zone through `backend: qemu-microvm` (vxedge 0.35.0 or later), which boots a bundle's root disk as `/dev/vda` from a snapshot and
  sets the guest's address with the kernel's `ip=` (ARCHITECTURE.md §9). The image is never written: every boot
  starts from AGL's image.

## What it is not

- Not republished. The images come from AGL's release server; this part pins and verifies them. That keeps the
  source of every byte with AGL, including the GPL kernel's: AGL publishes the sources and licence files beside
  the build, under `deploy/sources` and `deploy/licenses`.
- Not timed. On a host of another instruction set it runs under emulation (TCG), which is functional evidence only.
- Headless: the compositor runs with no display attached, and no input reaches the home screen.
- Not wired to the vehicle's signals yet: its Kuksa databroker serves only the guest itself.

## Verified

On 2026-11-21, with vxedge's root-disk change (released in 0.35.0), as a `qemu-microvm` node
under emulation: vxedge's `zones_qemu_microvm` test booted this bundle on a gateway port. The guest answered ICMP at
its pinned address and printed its login prompt; `down` stopped it, and a second boot answered again. Booted by
hand the same day, it reached systemd's `running` state with no failed units, and its compositor, home screen and
Kuksa databroker were active.

## Licences

The image bundles many packages under their own terms. AGL itemises them in the
[`license.manifest`](https://download.automotivelinux.org/AGL/release/vimba/22.0.1/qemuarm64/deploy/licenses/qemuarm64/agl-ivi-demo-qt-qemuarm64-20261028160403/license.manifest)
beside the build, and its `image_license.manifest` covers the kernel. Read on 2026-12-01, they list:

| Component | Terms AGL lists |
|---|---|
| Linux kernel | GPL-2.0 with the Linux syscall note |
| Home screen, launcher, `applaunchd`, Kuksa databroker and client | Apache-2.0 |
| AGL compositor | MIT |
| Qt | per module, with The Qt Company's commercial licence as the alternative. `qtbase`, `qtdeclarative` and `qtwayland` list GPL-3.0 with the Qt GPL exception, and a choice of LGPL-3.0, GPL-2.0 or GPL-3.0. `qtpositioning` and `qtshadertools` list no LGPL option |
| `bash`, `coreutils`, `gdb`, `sed`, `grep` and others | GPL-3.0, alone or with other licences |
| `ondemandnavi-config` | `Proprietary` |
| `linux-firmware-ath9k`, `linux-firmware-ralink` | the firmware vendors' licences |

`part.yaml` names the kernel's licence and points to the manifest for the rest. Check the manifest before
redistributing the bundle `build.sh` writes.

## Build

```
./build.sh [out-dir]
```

Needs `curl`, `xz` and `sha256sum`. Downloads about 750 MB and writes a bundle of about 5.8 GB.
