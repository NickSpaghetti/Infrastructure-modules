locals {
  emails = [for e in split(",", var.alert_emails) : trimspace(e) if trimspace(e) != ""]
}

resource "cloudflare_notification_policy" "usage_alert" {
  for_each = var.usage_alerts

  account_id  = var.account_id
  name        = each.value.name
  description = strcontains(lower(each.value.description), "opentofu") ? each.value.description : "${each.value.description} (Managed by OpenTofu)"
  alert_type  = "billing_usage_alert"
  enabled     = each.value.enabled

  mechanisms = {
    email = [for email in local.emails : { id = email }]
  }

  filters = {
    product = [each.value.product]
    limit   = [tostring(each.value.limit)]
  }
}
