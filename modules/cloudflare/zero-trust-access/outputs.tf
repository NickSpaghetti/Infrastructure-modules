output "policy_id" {
  description = "ID of the created Cloudflare Zero Trust Access policy."
  value       = cloudflare_zero_trust_access_policy.this.id
}

output "application_auds" {
  description = "Map of application key -> Cloudflare Access AUD tag."
  value = {
    for k, app in cloudflare_zero_trust_access_application.this : k => app.aud
  }
}

output "service_token_client_id" {
  description = "Cloudflare Access Service Token Client ID for CI smoke testing (null when create_service_token = false)."
  value       = var.create_service_token ? cloudflare_zero_trust_access_service_token.smoke[0].client_id : null
  sensitive   = true
}

output "service_token_client_secret" {
  description = "Cloudflare Access Service Token Client Secret for CI smoke testing (null when create_service_token = false)."
  value       = var.create_service_token ? cloudflare_zero_trust_access_service_token.smoke[0].client_secret : null
  sensitive   = true
}
