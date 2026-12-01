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

output "origin_certificate_pfx_base64" {
  description = "Base64-encoded PKCS#12 (.pfx) bundle for the Cloudflare Origin CA certificate (null when disabled)."
  value       = var.create_origin_ca_certificate ? pkcs12_from_pem.origin[0].result : null
  sensitive   = true
}

output "origin_certificate_password" {
  description = "Password protecting the Origin CA PKCS#12 (.pfx) bundle (null when disabled)."
  value       = var.create_origin_ca_certificate ? random_password.origin_pfx[0].result : null
  sensitive   = true
}

output "origin_certificate_expires_on" {
  description = "Expiration timestamp of the Cloudflare Origin CA certificate (null when disabled)."
  value       = var.create_origin_ca_certificate ? cloudflare_origin_ca_certificate.origin[0].expires_on : null
}
