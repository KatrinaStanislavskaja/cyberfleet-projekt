#!/usr/bin/env bash
set -euo pipefail
export MSYS_NO_PATHCONV=1
docker compose exec -T hq-controller sh -c 'mkdir -p /root/.ssh; test -f /root/.ssh/id_ed25519 || ssh-keygen -t ed25519 -N "" -f /root/.ssh/id_ed25519'
KEY=$(docker compose exec -T hq-controller cat /root/.ssh/id_ed25519.pub)
for h in backup-vault ws-dev-01 ws-fin-01 srv-app-01 kiosk-lobby iot-sensor-1 iot-cam-1; do
  echo "$KEY" | docker compose exec -T "$h" sh -c 'mkdir -p /root/.ssh && cat > /root/.ssh/authorized_keys && chmod 700 /root/.ssh && chmod 600 /root/.ssh/authorized_keys'
  echo "OK: $h"
done
