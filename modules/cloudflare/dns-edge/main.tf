locals {
  path_exclusions = [
    for p in var.cache_bypass_path_prefixes :
    "not starts_with(lower(http.request.uri.path), \"${lower(p)}\")"
  ]

  header_exclusions = [
    for h, v in var.cache_bypass_headers :
    "not any(http.request.headers[\"${lower(h)}\"][*] eq \"${v}\")"
  ]

  cache_expression = format(
    "(%s)",
    join(" and ", concat(["http.host eq \"${var.hostname}\""], local.path_exclusions, local.header_exclusions)),
  )
}

resource "cloudflare_dns_record" "origin" {
  zone_id = var.cloudflare_zone_id
  name    = var.hostname
  type    = var.origin_record_type
  content = var.origin_hostname
  ttl     = var.proxied ? 1 : 300
  proxied = var.proxied
  comment = "Managed by OpenTofu"
}

resource "cloudflare_dns_record" "txt" {
  for_each = var.txt_records

  zone_id = var.cloudflare_zone_id
  name    = each.key
  type    = "TXT"
  content = "\"${each.value}\""
  ttl     = 300
  comment = "Managed by OpenTofu"
}

resource "cloudflare_ruleset" "edge_cache" {
  count       = var.enable_origin_cache_rule ? 1 : 0
  zone_id     = var.cloudflare_zone_id
  name        = "${replace(var.hostname, ".", "-")}-edge-cache"
  description = "Managed by OpenTofu"
  kind        = "zone"
  phase       = "http_request_cache_settings"

  rules = [
    {
      action      = "set_cache_settings"
      description = "Cache public responses respecting origin Cache-Control"
      enabled     = true
      expression  = local.cache_expression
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

resource "tls_private_key" "origin" {
  count     = var.create_origin_ca_certificate ? 1 : 0
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "tls_cert_request" "origin" {
  count           = var.create_origin_ca_certificate ? 1 : 0
  private_key_pem = tls_private_key.origin[0].private_key_pem

  subject {
    common_name = var.hostname
  }

  dns_names = [var.hostname]
}

resource "cloudflare_origin_ca_certificate" "origin" {
  count              = var.create_origin_ca_certificate ? 1 : 0
  csr                = tls_cert_request.origin[0].cert_request_pem
  hostnames          = [var.hostname]
  request_type       = "origin-rsa"
  requested_validity = var.origin_ca_validity_days

  lifecycle {
    # Cloudflare GET /certificates/{id} omits csr and requested_validity in provider v5.
    ignore_changes = [csr, requested_validity]
  }
}

resource "random_password" "origin_pfx" {
  count   = var.create_origin_ca_certificate ? 1 : 0
  length  = 32
  special = false
}

resource "pkcs12_from_pem" "origin" {
  count           = var.create_origin_ca_certificate ? 1 : 0
  cert_pem        = cloudflare_origin_ca_certificate.origin[0].certificate
  private_key_pem = tls_private_key.origin[0].private_key_pem
  password        = random_password.origin_pfx[0].result
  encoding        = "legacyDES"
}
