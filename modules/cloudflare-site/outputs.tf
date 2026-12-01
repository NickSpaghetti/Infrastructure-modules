output "media_bucket_name" {
  description = "Name of the created public media R2 bucket."
  value       = cloudflare_r2_bucket.media.name
}

output "media_public_base_url" {
  description = "Public HTTPS base URL for media objects."
  value       = "https://${var.media_subdomain}.${var.custom_domain}"
}

output "cf_access_aud" {
  description = "Cloudflare Zero Trust Access AUD tag for /admin."
  value       = cloudflare_zero_trust_access_application.admin.aud
}

output "cf_api_access_aud" {
  description = "Cloudflare Zero Trust Access AUD tag for /api/admin (null when protect_api_admin = false)."
  value       = var.protect_api_admin ? cloudflare_zero_trust_access_application.api_admin[0].aud : null
}
