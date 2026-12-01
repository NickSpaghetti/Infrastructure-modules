# Apex CNAME (Cloudflare flattens apex CNAME automatically) -> Azure Container App
resource "cloudflare_dns_record" "apex" {
  zone_id = var.cloudflare_zone_id
  name    = var.custom_domain
  type    = "CNAME"
  content = var.container_app_fqdn
  ttl     = 1
  proxied = true
}

# Azure Container Apps custom-domain TXT ownership verification
resource "cloudflare_dns_record" "aca_asuid" {
  zone_id = var.cloudflare_zone_id
  name    = "asuid.${var.custom_domain}"
  type    = "TXT"
  content = "\"${var.custom_domain_verification_id}\""
  ttl     = 300
}

# Separate public-read R2 bucket for blog/devlog media (isolated from OpenTofu state bucket)
resource "cloudflare_r2_bucket" "media" {
  account_id = var.cloudflare_account_id
  name       = var.media_bucket_name
  location   = "ENAM"
}

resource "cloudflare_r2_custom_domain" "media" {
  account_id  = var.cloudflare_account_id
  bucket_name = cloudflare_r2_bucket.media.name
  domain      = "${var.media_subdomain}.${var.custom_domain}"
  zone_id     = var.cloudflare_zone_id
  enabled     = true
  min_tls     = "1.2"
}

# Free-tier Edge Cache Rule: cache public read routes respecting origin Cache-Control,
# case-insensitively bypassing /admin*, /api/admin*, /healthz*, and HTMX fragments (HX-Request: true).
resource "cloudflare_ruleset" "edge_cache" {
  zone_id = var.cloudflare_zone_id
  name    = "${replace(var.custom_domain, ".", "-")}-edge-cache"
  kind    = "zone"
  phase   = "http_request_cache_settings"

  rules = [
    {
      action      = "set_cache_settings"
      description = "Cache public HTML/RSS/sitemap/API respecting origin Cache-Control (bypass admin, healthz, and HTMX fragments)"
      enabled     = true
      expression  = "(http.host eq \"${var.custom_domain}\" and not starts_with(lower(http.request.uri.path), \"/admin\") and not starts_with(lower(http.request.uri.path), \"/api/admin\") and not starts_with(lower(http.request.uri.path), \"/healthz\") and not any(http.request.headers[\"hx-request\"][*] eq \"true\"))"
      action_parameters = {
        cache = true
        edge_ttl = {
          mode = "respect_origin"
        }
        browser_ttl = {
          mode = "respect_origin"
        }
      }
    }
  ]
}

# Cloudflare Zero Trust Access policy protecting /admin* (and /api/admin* when protect_api_admin = true)
resource "cloudflare_zero_trust_access_policy" "admin_allow_owner" {
  account_id = var.cloudflare_account_id
  name       = "Allow ${var.custom_domain} Admin"
  decision   = "allow"

  include = [
    {
      email = {
        email = var.admin_allowed_email
      }
    }
  ]
}

resource "cloudflare_zero_trust_access_application" "admin" {
  account_id       = var.cloudflare_account_id
  name             = "${var.custom_domain} Admin UI"
  domain           = "${var.custom_domain}/admin"
  type             = "self_hosted"
  session_duration = "24h"

  policies = [
    {
      id         = cloudflare_zero_trust_access_policy.admin_allow_owner.id
      precedence = 1
    }
  ]
}

resource "cloudflare_zero_trust_access_application" "api_admin" {
  count            = var.protect_api_admin ? 1 : 0
  account_id       = var.cloudflare_account_id
  name             = "${var.custom_domain} Admin API"
  domain           = "${var.custom_domain}/api/admin"
  type             = "self_hosted"
  session_duration = "24h"

  policies = [
    {
      id         = cloudflare_zero_trust_access_policy.admin_allow_owner.id
      precedence = 1
    }
  ]
}
