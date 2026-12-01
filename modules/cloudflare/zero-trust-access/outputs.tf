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
