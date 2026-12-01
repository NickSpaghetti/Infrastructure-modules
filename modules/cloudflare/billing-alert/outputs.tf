output "policy_ids" {
  description = "Map of logical alert name to Cloudflare Notification Policy UUID."
  value       = { for k, v in cloudflare_notification_policy.usage_alert : k => v.id }
}
