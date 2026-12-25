# agent/probe/app/vxprobe

The probe reflector a container node runs as its payload: `vxprobe reflect` answers vxedge's flow probes on
UDP `:9800`, and `/vxprobe send` drives them from inside the node. busybox provides the shell and `wget` the
flow checks use.

## What it is

- `vxprobe` from the [vxagents](https://github.com/vxedge/vxagents) v0.3.0 release (commit `b05bfa0`), the
  x86_64 GNU build, verified against the release tarball's sha256 before it is packaged.
- busybox from the official `busybox:1.37.0-musl` image (static, so independent of the base glibc), pinned by digest.
- On `debian:bookworm-slim`, pinned by digest: the release binary needs glibc 2.34 or later.
- Paths: `/vxprobe`, `/bin/busybox`. Entrypoint `vxprobe reflect`.

## What it is not

- Not a vehicle application: a measurement payload.
- x86_64 only, for now.

## Published

- `ghcr.io/vxedge/parts/agent/probe/app/vxprobe:0.3.0` (vxagents v0.3.0), `sha256:f0953d5bbf15f9f36cc6f93d1768ad07445386332a4483228bf8e0f434bea13a`
- `0.2.0` (vxagents v0.2.0), `sha256:860dc44caff3553f19e932ec7af181ca0f265340abb0c0f1e722794a3468bfd1`
- `0.1.1` (vxagents v0.1.1), `sha256:b3f22650146dcae004589d311fcd8f231bd2e058f8cb50a7d2a766519210fd6d`

## Build and publish

```sh
./parts/agent/probe/app/vxprobe/stage-release.sh
./scripts/publish/publish-container.sh parts/agent/probe/app/vxprobe 0.3.0
```
