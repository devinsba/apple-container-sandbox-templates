#!/bin/sh
# Starts paperclip. First run: onboarding writes its config (and starts the server, so stop that one).
# PAPERCLIP_ALLOWED_HOSTNAMES (space separated) lists Host names the server should accept, e.g. "paperclip.sandbox.svc".
set -e
C=$HOME/.paperclip/instances/default/config.json
if [ ! -f "$C" ]; then
  paperclipai onboard --yes --bind lan --no-install-service &
  P=$!
  until [ -f "$C" ]; do sleep 1; done
  sleep 2
  kill $P
  wait $P || true
fi
for h in ${PAPERCLIP_ALLOWED_HOSTNAMES:-}; do paperclipai allowed-hostname "$h"; done
exec paperclipai run
