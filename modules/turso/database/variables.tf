variable "organization_name" {
  type        = string
  description = "Turso organization slug."
}

variable "group_name" {
  type        = string
  default     = "default"
  description = "Existing Turso database group name (e.g. default)."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,32}$", var.group_name))
    error_message = "group_name must be 2-32 lowercase alphanumeric characters or hyphens."
  }
}

variable "database_name" {
  type        = string
  description = "Unique Turso database name within the organization."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,64}$", var.database_name))
    error_message = "database_name must be 2-64 lowercase alphanumeric characters or hyphens."
  }
}

variable "token_authorization" {
  type        = string
  default     = "full-access"
  description = "Database token authorization level (full-access or read-only)."

  validation {
    condition     = contains(["full-access", "read-only"], var.token_authorization)
    error_message = "token_authorization must be full-access or read-only."
  }
}

variable "token_expiration" {
  type        = string
  default     = "never"
  description = "Expiration duration for the database auth JWT (e.g. never, 30d)."
}
