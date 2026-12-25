# vxota — `VXE92-SOTA-ATPS`

`ghcr.io/vxedge/parts/svc/ota/app/vxota` · Apache-2.0 · no GPU

The OTA server (`keygen`/`publish`/`serve`) — H4's own service under test (OTA co-location
vs. ADAS slice SLA), `ARCHITECTURE.md` §8. Deployed on demand via `vxedge ota up
--experiment <manifest>`, stateless across runs apart from its `config.artifacts` directory.

## What it packages

`vxota` from the [vxota](https://github.com/vxedge/vxota) v0.1.2 release (commit `5e4d9d5`), the x86_64 GNU
build, verified against the release tarball's sha256 (`part.yaml`) before it is packaged. The source lives in
that repo; this part owns the published image. Its `upstream` pin is the Debian runtime base.

The image's entrypoint is `vxota`, so a placed service runs it as `vxota serve --artifacts-dir ... --listen ...`.

Published as `ghcr.io/vxedge/parts/svc/ota/app/vxota:0.1.2`,
`sha256:f1f69d7f69e475a6002d1de7d18f44b0bd08253d2b1da74bdd2d04f0630691af`. The previous image is `0.1.1`,
`sha256:38dc26f33a08dc0af3085e86caa07eb697559200d52c12e3730a7cd2e78e213d`.

## Build and publish

```sh
./parts/svc/ota/app/vxota/stage-release.sh
./scripts/publish/publish-container.sh parts/svc/ota/app/vxota 0.1.2
```

Bump the release, commit and checksum in `part.yaml` and `stage-release.sh` together when vxota moves.

## Dev/test builds

For local iteration, build straight from a `vxota` checkout instead — see that repo's own
`Containerfile.dev` (compiles from source in one step, no cross-repo staging). This part's
own recipe is the one `vxedge ota up` actually pulls; the dev one is not published anywhere.
