variable "account_id" {
  type        = string
  description = "Cloudflare account ID."
}

variable "alert_emails" {
  type        = string
  description = "Comma-separated list of email addresses to receive Cloudflare billing alerts."

  validation {
    condition     = length([for e in split(",", var.alert_emails) : trimspace(e) if trimspace(e) != ""]) > 0
    error_message = "alert_emails must contain at least one email address."
  }
}

variable "usage_alerts" {
  type = map(object({
    name        = string
    description = optional(string, "")
    product     = string
    limit       = number
    enabled     = optional(bool, true)
  }))
  description = "Map of Cloudflare billing_usage_alert policies keyed by logical name."
  default = {
    r2_class_a = {
      name        = "R2 Class A Operations (80% of Free Tier)"
      description = "Alert when monthly R2 Class A operations reach 800,000 (80% of 1M free tier)."
      product     = "r2_class_a_operations"
      limit       = 800000
    }
  }
}
