#!/bin/sh
# Run the Unvanquished dedicated server with /data as its home path.
# Config: /data/config/$CFG (plus maprotation.cfg etc. in /data/config).
set -eu
mkdir -p /data/config
cd /opt/unvanquished
# shellcheck disable=SC2086  # EXTRA_ARGS: more -set / +command arguments, word-split on purpose
exec ./daemonded -homepath /data -set net_port "$PORT" +exec "$CFG" $EXTRA_ARGS "$@"
