variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare Account ID."
}

variable "policy_name" {
  type        = string
  description = "Display name for the reusable Cloudflare Zero Trust Access allow policy."
}

variable "decision" {
  type        = string
  default     = "allow"
  description = "Access policy decision (allow, deny, non_identity, bypass)."

  validation {
    condition     = contains(["allow", "deny", "non_identity", "bypass"], var.decision)
    error_message = "decision must be allow, deny, non_identity, or bypass."
  }
}

variable "allowed_emails" {
  type        = list(string)
  default     = []
  description = "Optional list of allowlisted individual email addresses."
}

variable "allowed_email_domains" {
  type        = list(string)
  default     = []
  description = "Optional list of allowlisted email domains (e.g. example.com)."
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

variable "create_service_token" {
  type        = bool
  default     = false
  description = "Create a Cloudflare Access Service Token + non_identity Service Auth policy for automated CI smoke testing."
}

variable "service_token_name" {
  type        = string
  default     = null
  description = "Display name for the Service Token (defaults to '<policy_name> CI Smoke Token')."
}

variable "service_token_duration" {
  type        = string
  default     = "8760h"
  description = "Validity duration for the Service Token (e.g. '8760h' for 1 year or 'forever')."
}
