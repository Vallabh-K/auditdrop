# AuditDrop Project State — Day 10 Checkpoint

- **Date:** 2026-12-06
- **Current Phase:** Phase 1 — Local Linux, Networking & Web Stack Foundations
- **Completed Days:** Days 1–10
- **Next Scheduled Day:** Day 11
- **Billing Mode:** Local Only (`$0.00` spent)
- **Azure Account / Credit Clock:** Not Started (`0 of 30` calendar days used — paused until Day 31)

## Environment & Stack Verified (Ubuntu WSL2 — `~/auditdrop`)
- **Linux Core (Days 1–5):** Users/permissions, SSH key auth to GitHub, `systemd` services, Bash automation.
- **Networking & Subnetting (Days 6–7):** CIDR planning (`10.10.0.0/16`, Azure 5-IP subnet reservation), 4-step diagnostic ladder (`dig`, `ping`, `traceroute`, `ss`, `curl`).
- **Host Firewall (Day 8):** Least-privilege `ufw` baseline staged (`22`, `80`, `443` allow; `8080` deny; `ufw` kept inactive in WSL2 for VS Code safety) + live `iptables DROP` (`curl 28`) vs. `Connection refused` (`curl 7`) proof.
- **HTTPS Reverse Proxy (Day 9):** Nginx active on boot (`80` -> `301` redirect -> `443` self-signed TLS -> `127.0.0.1:8080`); private key locked at `/etc/nginx/ssl/auditdrop.key` (`600`, excluded from Git).
- **Observability & Logs (Day 10):** Verified `access.log`, `error.log` (`111: Connection refused` upstream proof), `grep` filtering, `journalctl -u nginx`, and 3-command muscle-memory drill.

## Key Repo Artifacts Through Day 10
- `infra/nginx/auditdrop.conf` — Production-style HTTPS reverse proxy template
- `docs/runbook-05-network-troubleshooting.md` — 4-step network troubleshooting ladder
- `docs/runbook-06-linux-firewall.md` — `ufw`/`iptables` baseline & `curl 7` vs. `28` triage
- `docs/runbook-07-nginx-reverse-proxy-tls.md` — Nginx reverse proxy, TLS hygiene & `502` triage
- `docs/runbook-08-log-triage-journalctl.md` — `access.log`, `error.log` & `journalctl` triage
