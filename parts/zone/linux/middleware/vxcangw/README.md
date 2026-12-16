# zone/linux/middleware/vxcangw

The CAN FD gateway of a zone controller. vxedge starts it beside the controller's payload, one per
entry of a vehicle's `gateways`: it joins the controller's CAN FD bus to the network, carrying the
DBC messages its routes name as IEEE 1722 ACF-CAN over UDP. The same image runs a test ECU,
`vxcangw echo`, which answers a request message with a reply that carries its payload.

## What it is

- `vxcangw` from the [vxagents](https://github.com/vxedge/vxagents) v0.3.0 release (commit `b05bfa0`), the x86_64 GNU
  build, verified against the release tarball's sha256 before it is packaged.
- On `debian:bookworm-slim`, pinned by digest: the release binary needs glibc.
- Path: `/vxcangw`. Entrypoint `vxcangw`; vxedge gives the subcommand and its flags.

## What it is not

- Not an ECU application: `vxcangw echo` times a message path, not door software.
- Not a CAN controller: the bus is a Linux `vxcan` pair, so bit timing and arbitration are not
  modelled.
- x86_64 only, for now.

## Build and publish

```sh
./parts/zone/linux/middleware/vxcangw/stage-release.sh
./scripts/publish/publish-container.sh parts/zone/linux/middleware/vxcangw 0.3.0
```
