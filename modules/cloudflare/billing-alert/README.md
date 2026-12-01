# `modules/cloudflare/billing-alert`

Provisions Cloudflare Usage-Based Billing Notification Policies (`cloudflare_notification_policy`, `alert_type = "billing_usage_alert"`) to email one or more recipients before approaching Free-tier ceilings (defaults to R2 Class A operations at 800,000 / 80% of 1M free tier).
