# Runbook 08: Linux Web Stack Log Triage (`access.log`, `error.log` & `journalctl`)

## The 3 Core Log Sources
| Log Source | Path / Command | What It Answers |
| :--- | :--- | :--- |
| Nginx Access Log | `/var/log/nginx/access.log` | **What** was requested (client IP, timestamp, HTTP method/URL, status code `200`/`301`/`404`/`502`). |
| Nginx Error Log | `/var/log/nginx/error.log` | **Why** it failed (e.g., `connect() failed (111: Connection refused) while connecting to upstream`). |
| systemd Journal | `sudo journalctl -u nginx -n 20 --no-pager` | **Service lifecycle** (did `nginx` start on boot, reload cleanly, or fail to start?). |

## Everyday Log Reading Commands
- Last N lines (never `cat` giant logs): `sudo tail -n 10 /var/log/nginx/error.log`
- Live real-time stream (`Ctrl+C` to stop): `sudo tail -f /var/log/nginx/access.log`
- Filter by HTTP status code (spaces prevent false matches): `sudo grep " 502 " /var/log/nginx/access.log | tail -n 5`
- Service boot/reload history without pager trap: `sudo journalctl -u nginx -n 10 --no-pager`

## Full Local Stack Triage Order (Days 7–10 Combined)
1. **DNS:** `dig +short <host> A` (`NOERROR` vs. `NXDOMAIN`)
2. **Reachability & Firewall:** `ping -c 2 <ip>`, `curl` exit `28` (firewall/NSG `DROP`) vs. exit `7` (`Connection refused`)
3. **Listening Ports:** `sudo ss -tlnp` (confirm `nginx` on `80`/`443` and backend on `127.0.0.1:8080`)
4. **Nginx Syntax & Service Health:** `sudo nginx -t`, `systemctl is-active nginx`, `sudo journalctl -u nginx -n 10 --no-pager`
5. **Request & Upstream Proof:** `sudo tail -n 10 /var/log/nginx/access.log` and `sudo tail -n 10 /var/log/nginx/error.log`
