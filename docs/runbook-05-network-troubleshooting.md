# Runbook 05: Linux & Azure Network Troubleshooting Ladder

## Core Port Reference
| Port | Protocol | Service |
| :--- | :--- | :--- |
| `22` | TCP | SSH remote management |
| `53` | UDP/TCP | DNS name resolution |
| `80` | TCP | HTTP (redirect to HTTPS in production) |
| `443` | TCP | HTTPS (TLS encrypted ingress) |
| `8080` | TCP | AuditDrop local/internal app listener (`127.0.0.1`) |

## 4-Step Incident Diagnostic Ladder
1. **DNS Resolution:** `dig +short <hostname> A` (check for `NOERROR` vs. `NXDOMAIN`).
2. **Routing & Reachability:** `ip route`, `ping -c 4 <ip>`, `traceroute -m 10 <ip>` *(note: firewalls/NSGs often drop ICMP, so failed ping alone does not prove HTTP is down)*.
3. **Listening Socket Check (on host):** `sudo ss -tulpn` (confirm process is bound to expected IP/port, e.g., `127.0.0.1:8080`).
4. **HTTP Application Response:** `curl -sI <url>` or `curl -si <url>` (`2xx` healthy, `3xx` redirect, `4xx` client/auth/path error, `5xx` server crash, `curl (7) Failed to connect` = nothing listening on that port).
