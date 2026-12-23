# zone/linux/app/cda-ecu-sim — `VXEEK-ZLNX-AS7V`

The ECU simulator of Eclipse OpenSOVD's
[classic diagnostic adapter](https://github.com/eclipse-opensovd/classic-diagnostic-adapter):
several simulated ECUs that answer UDS over DoIP, for a diagnostic stack to talk to.

## What it is

- Built from source at commit `14d7859`, the one S-CORE 1.0.0 builds its adapter from, so it
  matches the ECU databases in `hpc/ad/middleware/score-platform`. Upstream publishes no image.
- The build runs upstream's unit tests. Upstream's entry point and address script are unchanged.

## What it is not

- Not a real ECU, and not timed like one: it is a Java program. A request time that includes it
  says how long the whole path took, not how long an ECU takes.

## Run

| Variable | Meaning | Default |
|---|---|---|
| `USE_MULTIPLE_IPS` | `true` gives each ECU an address of its own on `eth0`. Needs `NET_ADMIN`, and a network of /16 or larger | unset |
| `SIM_NETWORK_INTERFACE` | the interface to serve on | `eth0` |
| `SIM_BROADCAST_ADDRESS` | where vehicle announcements go | `255.255.255.255` |

DoIP is on port 13400, TCP and UDP. The control API is on TCP 8181. The network must not translate
the DoIP broadcast: see `score-platform`'s README.

## Verified 2026-12-23, with S-CORE 1.0.0

With `score-platform`'s adapter: found by DoIP broadcast, variant detected, and its VIN, live data
and faults read over SOVD.

## Build

```sh
VXPARTS_NO_PUSH=1 ./scripts/publish/publish-container.sh parts/zone/linux/app/cda-ecu-sim 0.1.0
```

Not published yet.
