# AuditDrop Network & CIDR Allocation Plan

## RFC 1918 Private Address Strategy
- Spoke VNet (Workload — Phase 2 & 5): `vnet-auditdrop-dev-01` -> **`10.10.0.0/16`** (65,536 IPs)
- Hub VNet (Peering Lab — Phase 4): `vnet-hub-dev-01` -> **`10.20.0.0/16`** (non-overlapping for peering)

## Spoke Subnet Plan (`10.10.0.0/16`)
| Subnet Name | CIDR | Total IPs | Azure Usable IPs (-5) | Role |
| :--- | :--- | :--- | :--- | :--- |
| `snet-web-dev-01` | `10.10.1.0/24` | 256 | 251 | Ingress / Reverse Proxy tier (Block 2) |
| `snet-app-dev-01` | `10.10.2.0/24` | 256 | 251 | Private AuditDrop App VM tier |
| `snet-pe-dev-01` | `10.10.3.0/24` | 256 | 251 | Private Endpoints (Blob Storage & Key Vault — Phase 4) |

## Azure Reserved IP Rule (Per Subnet)
Azure reserves the first 4 IPs and the last 1 IP of every subnet:
- `+0`: Network address
- `+1`: Default gateway
- `+2`, `+3`: Azure DNS mapping
- Last IP: Network broadcast
