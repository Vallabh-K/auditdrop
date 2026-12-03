# Runbook 07: Nginx Reverse Proxy, Self-Signed TLS & Edge Triage

## AuditDrop Local Ingress Architecture
`Client` -> `Port 80 (301 Redirect)` -> `Port 443 (Nginx TLS Termination)` -> `127.0.0.1:8080 (Backend App)`

## Safe Nginx Change Workflow (Zero Downtime)
1. Edit config in `/etc/nginx/sites-available/auditdrop` (symlinked into `/etc/nginx/sites-enabled/`).
2. Always validate syntax first: `sudo nginx -t`
3. Apply without dropping live connections: `sudo systemctl reload nginx`
4. Verify listening ports: `sudo ss -tlnp | grep nginx`

## TLS Key Hygiene
- Public cert: `/etc/nginx/ssl/auditdrop.crt` (`644`, `root:root`)
- Private key: `/etc/nginx/ssl/auditdrop.key` (`600`, `root:root` — NEVER commit to Git)

## Edge & Proxy Incident Triage Map
| Observed Signal | Meaning | First Check |
| :--- | :--- | :--- |
| `301 Moved Permanently` (`Location: https://...`) | Normal HTTP -> HTTPS redirect working | None (expected on Port `80`) |
| `curl: (60) SSL certificate verify failed` | TLS is active, but cert is self-signed/untrusted or expired | Use `curl -k` for local self-signed tests; inspect cert with `openssl x509 -noout -dates` |
| `HTTP 502 Bad Gateway` | **Nginx is healthy**, but backend on `127.0.0.1:8080` is down/refused | `sudo ss -tlnp \| grep 8080`, check backend service status |
| `curl: (7) Failed to connect` on `443` | **Nginx itself** is stopped or not bound to `443` | `systemctl status nginx`, `sudo ss -tlnp \| grep nginx` |
| `HTTP 404` / stale responses | Backend is up, but wrong path or old process holding port `8080` | `sudo ss -tlnp \| grep 8080` to spot stale PID |
