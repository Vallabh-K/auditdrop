#!/usr/bin/env bash
set -euo pipefail

while true; do
  echo "$(date -u +"%Y-%m-%dT%H:%M:%SZ") [INFO] auditdrop-heartbeat alive (user=$(whoami), pid=$$)"
  sleep 10
done
