# Runbook 02: SSH Key Hygiene & GitHub Remote

## Key Inventory (Workstation)
- Key path: `~/.ssh/id_ed25519_github` (Algorithm: `ed25519`)
- Scope: GitHub Git operations only (isolated via `~/.ssh/config` with `IdentitiesOnly yes`)
- Separate SSH keypair will be provisioned for Azure Linux VMs in Phase 2.

## Mandatory Permissions
- `~/.ssh`: `700`
- Private key & `~/.ssh/config`: `600`
- Public key (`.pub`): `644`

## Verification Command
- `ssh -T git@github.com`
