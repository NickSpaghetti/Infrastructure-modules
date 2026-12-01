variable "project_name" {
  type        = string
  description = "Short project identifier used to compose Azure resource names (2-16 lowercase alphanumeric/hyphen chars)."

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

variable "target_port" {
  type        = number
  default     = 8080
  description = "Container HTTP listening port."
}

variable "health_check_path" {
  type        = string
  default     = "/healthz"
  description = "HTTP path for liveness and readiness probes."
}

variable "cpu" {
  type        = number
  default     = 0.25
  description = "vCPU allocation per replica."
}

variable "memory" {
  type        = string
  default     = "0.5Gi"
  description = "Memory allocation per replica."
}

variable "min_replicas" {
  type        = number
  default     = 0
  description = "Minimum replica count (0 enables scale-to-zero)."
}

variable "max_replicas" {
  type        = number
  default     = 1
  description = "Maximum replica count."
}

variable "http_concurrent_requests" {
  type        = number
  default     = 50
  description = "HTTP concurrency threshold per replica for scale-out."
}

variable "env_vars" {
  type        = map(string)
  default     = {}
  description = "Non-sensitive environment variables injected into the container."
}

variable "secrets" {
  type        = map(string)
  default     = {}
  sensitive   = true
  description = "Map of environment variable name -> secret value. Each entry is stored as an Azure Container App secret and wired via secret_name."
}

variable "external_ingress" {
  type        = bool
  default     = true
  description = "Expose Container App ingress externally (set false for internal-only services)."
}

variable "log_retention_days" {
  type        = number
  default     = 30
  description = "Log Analytics workspace retention period in days."
}

variable "log_daily_quota_gb" {
  type        = number
  default     = 0.16
  description = "Log Analytics daily ingestion quota target in GB."
}

variable "enable_budget" {
  type        = bool
  default     = true
  description = "Create an Azure consumption budget alert on the Resource Group."
}

variable "allowed_ingress_cidrs" {
  type        = list(string)
  default     = []
  description = "Optional list of CIDR blocks allowed to reach the Container App ingress. When non-empty, all other direct internet traffic is denied."
}

variable "budget_alert_email" {
  type        = string
  default     = null
  description = "Email address receiving Azure consumption budget notifications (required when enable_budget = true)."
}

variable "budget_start_date" {
  type        = string
  default     = null
  description = "First day of the creation month in RFC3339 UTC (e.g. 2026-12-01T00:00:00Z). Required when enable_budget = true; keep stable after initial apply."

  validation {
    condition     = var.budget_start_date == null || can(regex("^[0-9]{4}-[0-9]{2}-01T00:00:00Z$", var.budget_start_date))
    error_message = "budget_start_date must be null or the first day of a month in RFC3339 UTC format (YYYY-MM-01T00:00:00Z)."
  }
}

variable "monthly_budget_usd" {
  type        = number
  default     = 1
  description = "Monthly Azure consumption budget threshold in USD."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Additional Azure resource tags merged onto all taggable resources."
}
