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
}

resource "cloudflare_dns_record" "txt" {
  for_each = var.txt_records

  zone_id = var.cloudflare_zone_id
  name    = each.key
  type    = "TXT"
  content = "\"${each.value}\""
  ttl     = 300
}

resource "cloudflare_ruleset" "edge_cache" {
  count   = var.enable_origin_cache_rule ? 1 : 0
  zone_id = var.cloudflare_zone_id
  name    = "${replace(var.hostname, ".", "-")}-edge-cache"
  kind    = "zone"
  phase   = "http_request_cache_settings"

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
