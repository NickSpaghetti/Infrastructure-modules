# Infrastructure-modules

Reusable, single-purpose, provider-organized OpenTofu modules consumed by Terragrunt in `Infrastructure-live`.

## Modules
- `modules/azure/container-app` — Generic Azure Container Apps Consumption deployment (`env_vars`, `secrets`, `allowed_ingress_cidrs`, health probes, Log Analytics, consumption budget alert).
- `modules/cloudflare/r2-bucket` — Standalone Cloudflare R2 bucket with optional public custom domain.
- `modules/cloudflare/zero-trust-access` — Reusable Cloudflare Zero Trust Access allow policy and map of protected applications.
- `modules/cloudflare/dns-edge` — Generic Cloudflare proxied DNS CNAME, optional TXT verification records, and optional origin-respecting Edge Cache Rule.
- `modules/turso/database` — Turso group, libSQL database with storage size guardrail, and database auth JWT (`celest-dev/turso`).
