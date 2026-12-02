# Runbook 06: Linux Firewalls (ufw & iptables) & Azure NSG Mapping

## AuditDrop Host Firewall Policy (Baseline for Phase 2 Azure VMs)
- Default Inbound: `DENY`
- Default Outbound: `ALLOW`
- Allowed Inbound:
  - `22/tcp` — SSH administration (restricted to admin source IP in Azure NSG)
  - `80/tcp` — HTTP (redirect only)
  - `443/tcp` — HTTPS (Nginx reverse proxy ingress)
- Explicitly Denied Inbound:
  - `8080/tcp` — Internal AuditDrop backend (reachable only via loopback `127.0.0.1` from Nginx)

## Incident Triage Signal: Connection Refused vs. Timed Out
| Error Signal | Curl Exit Code | Likely Root Cause | First Check |
| :--- | :--- | :--- | :--- |
| `Failed to connect` / `Connection refused` | `7` | No process listening on target port (or `REJECT` rule) | `sudo ss -tlnp`, `systemctl status` |
| `Connection timed out` | `28` | Firewall `DROP` or Azure NSG Deny silently discarding packets | `sudo iptables -L INPUT -n --line-numbers`, Azure NSG rules |

## Linux Firewall -> Azure Cloud Mapping
- `ufw` / `iptables` `INPUT` chain -> **Azure NSG Inbound Security Rules** (top-down priority evaluation)
- `iptables -t nat` (`POSTROUTING MASQUERADE`) -> **Phase 5 $0 NAT VM** (replaces paid Azure NAT Gateway)
