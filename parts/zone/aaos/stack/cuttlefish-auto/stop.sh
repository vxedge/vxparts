#!/bin/sh
# Stop this AAOS guest through cvd, which keeps its instance record consistent. Never a host-wide reset.
# The guest's group is named to cvd: without that, cvd refuses as soon as the host knows a second group.
set -eu
home=${VXEDGE_AAOS_HOME:?set VXEDGE_AAOS_HOME to the cuttlefish-auto build}
cd "$home"
group=$(env HOME="$home" cvd fleet 2>/dev/null | python3 -c '
import json, os, sys
home = os.path.realpath(sys.argv[1])
for g in json.load(sys.stdin)["groups"]:
    if os.path.realpath(os.path.dirname(g["metrics_dir"])) == home:
        print(g["group_name"])
        break
' "$home")
[ -n "$group" ] || { echo "stop: cvd knows no guest of $home" >&2; exit 1; }
exec env HOME="$home" cvd --group_name="$group" stop
