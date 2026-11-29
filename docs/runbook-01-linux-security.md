# Runbook 01: Linux Service Account & Directory Permissions

## Service Identity
- User / Group: `auditdrop:auditdrop` (system account, no home directory, `/usr/sbin/nologin`)

## Directory & File Permission Matrix
| Path | Owner:Group | Mode | Purpose |
| :--- | :--- | :--- | :--- |
| `/etc/auditdrop` | `root:auditdrop` | `750` | App config directory (read-only for service) |
| `/etc/auditdrop/signing.key` | `root:auditdrop` | `640` | Local dev HMAC key placeholder (replaced by Key Vault in Phase 3) |
| `/var/lib/auditdrop/staging` | `auditdrop:auditdrop` | `750` | Artifact staging directory (read/write for service) |
| `/var/log/auditdrop` | `auditdrop:auditdrop` | `750` | Local application logs |

## Security Rationale
- Non-root execution contains blast radius if the API process is compromised.
- `root:auditdrop` + `640`/`750` on `/etc/auditdrop` stops the service from modifying its own config or credentials.
