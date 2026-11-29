# Runbook 04: Automated Bash Health Check

## Script Location
- Path: `scripts/auditdrop-healthcheck.sh`
- Defensive shell mode: `set -euo pipefail`

## Checks Performed
1. `auditdrop-heartbeat.service` is `active` via `systemctl is-active --quiet`.
2. `/etc/auditdrop` exists and matches mode `750`.
3. `/var/log/auditdrop` exists and matches mode `750`.

## Exit Code Contract
- `0`: All checks passed (`HEALTHY`).
- `1`: One or more checks failed (`UNHEALTHY` — safe for CI/CD gates and monitoring alerts).
