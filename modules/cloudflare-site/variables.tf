variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare Account ID."
}

variable "cloudflare_zone_id" {
  type        = string
  description = "Cloudflare DNS Zone ID for custom_domain."
}

variable "custom_domain" {
  type        = string
  description = "Apex domain name managed in Cloudflare (e.g. example.com)."
}

variable "media_subdomain" {
  type        = string
  default     = "media"
  description = "Subdomain prefix serving public R2 media objects."
}

variable "media_bucket_name" {
  type        = string
  description = "Dedicated public-read R2 bucket name (isolated from IaC state bucket)."
}

variable "container_app_fqdn" {
  type        = string
  description = "Origin FQDN of the Azure Container App."
}

variable "custom_domain_verification_id" {
  type        = string
  description = "Azure Container Apps custom domain TXT verification token."
}

variable "admin_allowed_email" {
  type        = string
  description = "Allowlisted owner email for Cloudflare Zero Trust Access."
}

variable "protect_api_admin" {
  type        = bool
  default     = true
  description = "Protect /api/admin* behind the same Cloudflare Zero Trust Access policy (fail-closed by default)."
}
