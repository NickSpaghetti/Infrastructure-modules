variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare Account ID."
}

variable "policy_name" {
  type        = string
  description = "Display name for the reusable Cloudflare Zero Trust Access allow policy."
}

variable "allowed_emails" {
  type        = list(string)
  description = "List of allowlisted email addresses permitted by this policy."

  validation {
    condition     = length(var.allowed_emails) > 0
    error_message = "allowed_emails must contain at least one email address."
  }
}

variable "applications" {
  type = map(object({
    name             = string
    domain           = string
    type             = optional(string, "self_hosted")
    session_duration = optional(string, "24h")
  }))
  description = "Map of key -> Access application definition (domain may include a path prefix such as example.com/admin; type defaults to self_hosted)."
}
