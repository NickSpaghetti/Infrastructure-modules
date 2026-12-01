# Infrastructure-modules

Reusable, versioned OpenTofu modules consumed by Terragrunt in `Infrastructure-live`.

## Modules
- `modules/turso-database` — Turso group (`iad` next to Azure `eastus2`), libSQL database with storage size guardrail (`500mb`), and database auth JWT output (`celest-dev/turso`).
- `modules/azure-container-app` — Azure Resource Group, Log Analytics (`0.16 GB/day` target), Container Apps Consumption (`0.25 vCPU / 0.5Gi`, scale-to-zero), Cloudflare IP ingress allowlist, HTTP concurrency rule, and `$1/month` consumption budget alert.
- `modules/cloudflare-site` — Proxied apex DNS + ACA ownership TXT, public R2 media bucket + custom domain, Free-tier Edge Cache Rule (case-insensitively bypassing admin, healthz, & HTMX fragments), and Cloudflare Zero Trust Access policies (`/admin` + `/api/admin`).
