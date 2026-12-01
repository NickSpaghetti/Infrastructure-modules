output "hostname" {
  description = "Configured public hostname."
  value       = cloudflare_dns_record.origin.name
}

output "origin_record_id" {
  description = "Cloudflare DNS record ID for the origin CNAME."
  value       = cloudflare_dns_record.origin.id
}

output "cache_ruleset_id" {
  description = "Cloudflare Edge Cache ruleset ID (null when enable_origin_cache_rule = false)."
  value       = var.enable_origin_cache_rule ? cloudflare_ruleset.edge_cache[0].id : null
}
