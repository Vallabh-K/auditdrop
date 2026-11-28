# AuditDrop — Enterprise Compliance Artifact Intake Gateway

Incremental 84-day Azure Cloud Engineering project built from local Linux foundations to automated Azure IaC, containers, and observability.

## Naming & Tagging Standard (CAF-Aligned)
- Workload prefix: `auditdrop`
- Environment: `dev`
- Resource naming pattern: `[resource-type]-auditdrop-[env]-[instance]` (e.g., `rg-auditdrop-dev-01`)
- Mandatory tags: `project=auditdrop`, `env=dev`, `owner=platform-eng`, `cost_center=finops-zero`, `managed_by=terraform`

## TLS & Domain Decision
- No custom domain owned: local and cloud HTTPS labs use self-signed TLS certificates or Cloudflare Quick Tunnels (`trycloudflare.com`).
