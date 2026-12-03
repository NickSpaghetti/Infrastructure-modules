# Infrastructure-modules

Reusable, single-purpose, provider-organized OpenTofu modules consumed by Terragrunt in `Infrastructure-live`.

## Modules

### Azure
- `modules/azure/container-app` — Azure Container Apps Consumption deployment (`env_vars`, `secrets`, `allowed_ingress_cidrs`, health probes, Log Analytics with daily cap).
- `modules/azure/container-app-custom-domain` — Uploads a PKCS#12 (`.pfx`) certificate to a Container Apps Environment (`create_before_destroy`) and binds a custom domain with `SniEnabled`.
- `modules/azure/budget-alert` — Resource-Group-scoped Azure Consumption budget alert (Actual + Forecasted thresholds).
- `modules/azure/subscription-budget-alert` — Subscription-wide Azure Consumption budget alert with an optional Consumption Logic App + Action Group + Managed Identity RBAC kill-switch to stop Container Apps at threshold.

### Cloudflare
- `modules/cloudflare/r2-bucket` — Cloudflare R2 bucket (`prevent_destroy = true`), optional public custom domain, lifecycle rules, and optional bucket-scoped S3 API credentials (`cloudflare_account_token`).
- `modules/cloudflare/zero-trust-access` — Reusable Cloudflare Zero Trust Access allow policy, protected applications, and optional `non_identity` Service Token for CI smoke tests.
- `modules/cloudflare/dns-edge` — Proxied DNS record, optional TXT verification records, optional origin-respecting Edge Cache Rule, and optional 15-year Cloudflare Origin CA certificate + PKCS#12 `.pfx` bundle.
- `modules/cloudflare/cache-purge-token` — Zone-scoped least-privilege Cloudflare Account API Token (`Cache Purge` only) for instant on-demand edge cache invalidation.
- `modules/cloudflare/billing-alert` — Cloudflare account-level billing/usage notification policy (e.g. R2 Class A ops threshold).

### Turso
- `modules/turso/database` — Turso libSQL database (`prevent_destroy = true`) and database-scoped auth JWT (`jpedroh/turso`).

> **Stateful resource protection**: `turso_database.this` and `cloudflare_r2_bucket.this` set `lifecycle { prevent_destroy = true }`. Intentional decommissioning requires removing the resource from state (`tofu state rm`) or deleting via provider console/CLI.
