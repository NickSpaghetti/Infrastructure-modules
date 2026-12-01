variable "group_name" {
  type        = string
  description = "Turso database group name (lowercase alphanumeric and hyphens)."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,32}$", var.group_name))
    error_message = "group_name must be 2-32 lowercase alphanumeric characters or hyphens."
  }
}

variable "primary_region" {
  type        = string
  default     = "iad"
  description = "Primary Turso region code (e.g. iad for Ashburn VA, closest to Azure eastus2)."
}

variable "database_name" {
  type        = string
  description = "Unique Turso database name within the organization."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,64}$", var.database_name))
    error_message = "database_name must be 2-64 lowercase alphanumeric characters or hyphens."
  }
}

variable "size_limit" {
  type        = string
  default     = "500mb"
  description = "Maximum database storage size guardrail (e.g. 500mb)."
}

variable "token_expiration" {
  type        = string
  default     = "never"
  description = "Expiration duration for the database auth JWT (e.g. never, 30d)."
}
