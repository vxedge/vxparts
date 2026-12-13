# vxvhal — `VXELD-SSIG-AIVA`

`ghcr.io/vxedge/parts/svc/signal/app/vxvhal` · Apache-2.0 · no GPU

The Vehicle HAL server of an Android Automotive zone: it serves AAOS's gRPC Vehicle HAL
(`GRPCVehicleHardware`'s `VehicleServer`, AOSP `android17-release`) from COVESA VSS signals in a Kuksa
databroker, so CarService in the guest reads the vehicle's signals over the slice (`ARCHITECTURE.md` §9).
It is the payload of the cockpit gateway node in `vx-reference-sedan-03`. It is not a vendor Vehicle HAL.

## What it packages

`vxvhal` from the [vxvhal](https://github.com/vxedge/vxvhal) v0.3.1 release (commit `462adb0`), the static
x86_64 musl build, verified by `stage-release.sh` against the release tarball's sha256 (`part.yaml`) before
it is packaged, and the release's default mapping at `/etc/vxvhal/mapping.yaml`: `PERF_VEHICLE_SPEED`,
`ENGINE_RPM`, `PERF_ODOMETER` and `GEAR_SELECTION`, read-only, and `HVAC_TEMPERATURE_SET` for the driver seat,
read and write. The image is `FROM scratch`: the binary and the mapping only.

It listens on `0.0.0.0:9300` and reads the databroker at `127.0.0.1:55555`, so place the vehicle's signal
plane on the node that runs it, as a gateway ECU hosts both, or set `KUKSA_ANDROID_VHAL_DATABROKER`.
`KUKSA_ANDROID_VHAL_MAPPING` points at another mapping. Up to part 0.1.1 these settings were named `VXVHAL_*`;
0.3.1 ignores the old names.

The port has no TLS or authentication. Any peer that reaches it can read the mapped properties and, since the
default mapping has a writable one, request the driver's temperature setpoint. Keep it on the vehicle's slice.

## Build and publish

```sh
./parts/svc/signal/app/vxvhal/stage-release.sh
./scripts/publish/publish-container.sh parts/svc/signal/app/vxvhal 0.3.1
```

Bump the release, commit and checksum in `part.yaml` and `stage-release.sh` together when vxvhal moves.

## Published

`0.1.0`: `sha256:313f44bd558be6783287f45fa45c2439d336951e2d65f4ca5c2df63ce6f85423`, 11 `org.vxedge.*` labels.
`0.1.1`: `sha256:41ee94eaa596c59dafc3e934fe3014b0ee8af3084ac1fb4a94d02644b92c744e`, stops on SIGTERM.
`0.3.1`: `sha256:805ff41909ad72ba7b3c60131b762b1ee545a9abd1e1eaa0b87f99401ae41f0f`, settings renamed to `KUKSA_ANDROID_VHAL_*`.
A vehicle pins it by digest.
