output "token_id" {
  description = "ID of the zone-scoped Cache Purge API token."
  value       = cloudflare_account_token.cache_purge.id
}

output "token_value" {
  description = "Bearer token value for Cloudflare Cache Purge API calls."
  value       = cloudflare_account_token.cache_purge.value
  sensitive   = true
}

output "zone_id" {
  description = "Cloudflare Zone ID this token is scoped to."
  value       = var.cloudflare_zone_id
}
