variable "group_name" {
  type        = string
  description = "Turso database group name (lowercase alphanumeric and hyphens)."

  validation {
    condition     = can(regex("^[a-z0-9-]{2,32}$", var.group_name))
    error_message = "group_name must be 2-32 lowercase alphanumeric characters or hyphens."
  }
}

variable "create_group" {
  type        = bool
  default     = false
  description = "Create a dedicated Turso group (requires Scaler+ plan for >1 group). When false, uses existing group_name (e.g. default)."
}

variable "primary_region" {
  type        = string
  default     = "aws-us-east-1"
  description = "Primary Turso AWS region code (e.g. aws-us-east-1 for Virginia)."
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
  default     = null
  description = "Optional maximum database storage size guardrail (e.g. 500mb). Leave null on Turso Free tier."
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
