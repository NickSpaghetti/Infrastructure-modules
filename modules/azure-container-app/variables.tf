variable "project_name" {
  type        = string
  description = "Short project identifier used to compose Azure resource names (max 16 lowercase alphanumeric/hyphen chars)."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,16}$", var.project_name))
    error_message = "project_name must be 2-16 lowercase alphanumeric characters or hyphens so composed Container App names stay within Azure's 32-char limit."
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment name (e.g. prod, stage, dev)."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,8}$", var.environment))
    error_message = "environment must be 2-8 lowercase alphanumeric characters or hyphens."
  }
}

variable "azure_region" {
  type        = string
  description = "Azure region for all resources in this module (e.g. eastus2)."
}

variable "container_image" {
  type        = string
  description = "Immutable container image reference (e.g. ghcr.io/org/app:v0.1.0)."

  validation {
    condition     = !endswith(var.container_image, ":latest")
    error_message = "container_image must use an immutable version tag or digest, not :latest."
  }
}

variable "allowed_ingress_cidrs" {
  type        = list(string)
  default     = []
  description = "Optional list of CIDR blocks allowed to reach the Container App ingress (e.g. Cloudflare edge IPv4/IPv6 ranges). When non-empty, all other direct internet traffic to the ACA FQDN is denied."
}

variable "budget_alert_email" {
  type        = string
  description = "Email address receiving Azure consumption budget notifications."
}

variable "budget_start_date" {
  type        = string
  description = "First day of the creation month in RFC3339 UTC (e.g. 2026-12-01T00:00:00Z). Keep stable after initial apply."

  validation {
    condition     = can(regex("^[0-9]{4}-[0-9]{2}-01T00:00:00Z$", var.budget_start_date))
    error_message = "budget_start_date must be the first day of a month in RFC3339 UTC format (YYYY-MM-01T00:00:00Z)."
  }
}

variable "monthly_budget_usd" {
  type        = number
  default     = 1
  description = "Monthly Azure consumption budget threshold in USD."
}

variable "turso_database_url" {
  type        = string
  sensitive   = true
  description = "Turso HTTPS database URL (https://...)."
}

variable "turso_auth_token" {
  type        = string
  sensitive   = true
  description = "Turso database authentication token."
}

variable "cf_access_team_domain" {
  type        = string
  description = "Cloudflare Zero Trust Access team domain (e.g. team.cloudflareaccess.com)."
}

variable "cf_access_aud" {
  type        = string
  sensitive   = true
  description = "Cloudflare Zero Trust Access application AUD tag."
}

variable "cf_access_allowed_email" {
  type        = string
  description = "Allowlisted admin email verified from Cloudflare Access JWTs."
}

variable "admin_api_token" {
  type        = string
  sensitive   = true
  description = "Bearer token for /api/admin/* CLI publishing endpoints."
}

variable "r2_endpoint_url" {
  type        = string
  description = "S3-compatible endpoint URL for media object storage (e.g. https://<account>.r2.cloudflarestorage.com)."
}

variable "r2_bucket_name" {
  type        = string
  description = "Dedicated public media bucket name (isolated from IaC state bucket)."
}

variable "r2_access_key_id" {
  type        = string
  sensitive   = true
  description = "Scoped S3/R2 access key ID for the media bucket."
}

variable "r2_secret_access_key" {
  type        = string
  sensitive   = true
  description = "Scoped S3/R2 secret access key for the media bucket."
}

variable "r2_public_base_url" {
  type        = string
  description = "Public HTTPS base URL serving media bucket objects (e.g. https://media.example.com)."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Additional Azure resource tags merged onto all taggable resources."
}
