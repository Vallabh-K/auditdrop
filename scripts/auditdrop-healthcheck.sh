#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="auditdrop-heartbeat.service"
CONFIG_DIR="/etc/auditdrop"
LOG_DIR="/var/log/auditdrop"
FAILURES=0

echo "=== AuditDrop Local Health Check ($(date -u +"%Y-%m-%dT%H:%M:%SZ")) ==="

# Check 1: Is the systemd service running?
if systemctl is-active --quiet "$SERVICE_NAME"; then
  echo "[PASS] Service $SERVICE_NAME is active"
else
  echo "[FAIL] Service $SERVICE_NAME is NOT active"
  FAILURES=$((FAILURES + 1))
fi

# Check 2: Does /etc/auditdrop exist with 750 permissions?
if [ -d "$CONFIG_DIR" ] && [ "$(stat -c "%a" "$CONFIG_DIR")" = "750" ]; then
  echo "[PASS] $CONFIG_DIR exists with mode 750"
else
  echo "[FAIL] $CONFIG_DIR missing or permissions drifted from 750"
  FAILURES=$((FAILURES + 1))
fi

# Check 3: Does /var/log/auditdrop exist with 750 permissions?
if [ -d "$LOG_DIR" ] && [ "$(stat -c "%a" "$LOG_DIR")" = "750" ]; then
  echo "[PASS] $LOG_DIR exists with mode 750"
else
  echo "[FAIL] $LOG_DIR missing or permissions drifted from 750"
  FAILURES=$((FAILURES + 1))
fi

if [ "$FAILURES" -gt 0 ]; then
  echo "RESULT: UNHEALTHY ($FAILURES check(s) failed)"
  exit 1
fi

echo "RESULT: HEALTHY (all checks passed)"
exit 0
