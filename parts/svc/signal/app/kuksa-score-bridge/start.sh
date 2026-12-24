#!/bin/sh
# Starts the KUKSA databroker with its mw::com provider, and the S-CORE cabin app beside it. Either one
# ending ends the container, so a crash is visible from outside.
#
#   start.sh [--insecure] [--address IP] [--port PORT]     the arguments vxedge gives a databroker
#   SPEED_M_S (20): the speed the app publishes
# This build has no TLS or authorization to turn off, so --insecure is accepted and changes nothing.
set -u
ip=0.0.0.0 port=55555
while [ $# -gt 0 ]; do case "$1" in
  --insecure) shift ;;
  --address) ip=$2; shift 2 ;;
  --port) port=$2; shift 2 ;;
  *) echo "start: unknown argument $1" >&2; exit 2 ;;
esac; done
# S-CORE's discovery files outlive a container's stop, the shared memory they name does not: the app would
# find a service that is gone, and end.
rm -rf /tmp/mw_com_lola
/opt/bridge/databroker-mw-com --address "$ip:$port" --provider-config /opt/bridge/provider.json \
  --score-config /opt/bridge/bridge.json & broker=$!
/opt/bridge/cabin-app /opt/bridge/app.json "${SPEED_M_S:-20}" 4000000000 & app=$!
trap 'kill $app $broker 2>/dev/null; wait; exit 0' TERM INT
while kill -0 $broker 2>/dev/null && kill -0 $app 2>/dev/null; do sleep 1 & wait $!; done
echo "start: the databroker or the S-CORE app ended" >&2
kill $app $broker 2>/dev/null
exit 1
