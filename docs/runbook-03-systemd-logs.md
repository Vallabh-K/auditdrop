# Runbook 03: Process Management, systemd & journalctl

## Service Unit
- Unit name: `auditdrop-heartbeat.service` (placeholder worker until AuditDrop v1.0 on Day 10)
- Installed unit path: `/etc/systemd/system/auditdrop-heartbeat.service`
- Binary/script path: `/usr/local/bin/auditdrop-heartbeat.sh` (`755`)
- Runtime user/group: `auditdrop:auditdrop`
- Self-healing policy: `Restart=on-failure`, `RestartSec=3`

## Standard On-Call Commands
- Reload after unit edit: `sudo systemctl daemon-reload`
- Check health: `systemctl status auditdrop-heartbeat.service --no-pager`
- Inspect live process & PID: `ps -u auditdrop -o user,pid,ppid,cmd`
- Read recent logs: `sudo journalctl -u auditdrop-heartbeat.service -n 20 --no-pager`
