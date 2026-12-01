variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare Account ID."
}

variable "bucket_name" {
  type        = string
  description = "R2 bucket name (3-63 lowercase alphanumeric characters or hyphens)."

  validation {
    condition     = can(regex("^[a-z0-9-]{3,63}$", var.bucket_name))
    error_message = "bucket_name must be 3-63 lowercase alphanumeric characters or hyphens."
  }
}

variable "location" {
  type        = string
  default     = "ENAM"
  description = "R2 bucket location hint (e.g. ENAM, WNAM, WEUR, EEUR, APAC)."
}

variable "custom_domain" {
  type        = string
  default     = null
  description = "Optional public custom domain mapped to this bucket (e.g. media.example.com). Leave null for private buckets."
}

variable "cloudflare_zone_id" {
  type        = string
  default     = null
  description = "Cloudflare Zone ID required when custom_domain is set."
}

variable "min_tls" {
  type        = string
  default     = "1.2"
  description = "Minimum TLS version for the custom domain."
}

variable "abort_multipart_days" {
  type        = number
  default     = 7
  description = "Automatically abort incomplete multipart uploads after this many days."
}

variable "expire_objects_after_days" {
  type        = number
  default     = null
  description = "Optional lifecycle rule: automatically delete objects after this many days (e.g. 30 for dev buckets; null keeps objects indefinitely)."
}

variable "create_s3_credentials" {
  type        = bool
  default     = false
  description = "Create a bucket-scoped Cloudflare Account API token and export S3-compatible access_key_id and secret_access_key."
}
