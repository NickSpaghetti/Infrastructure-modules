variable "resource_group_name" {
  type        = string
  description = "Existing Azure Resource Group name to attach the monthly consumption budget to."
}

variable "budget_name" {
  type        = string
  description = "Name of the Azure consumption budget resource."
}

variable "monthly_budget_usd" {
  type        = number
  default     = 1
  description = "Monthly Azure consumption budget threshold in USD."
}

variable "start_date" {
  type        = string
  description = "First day of the creation month in RFC3339 UTC (e.g. 2026-12-01T00:00:00Z). Keep stable after initial apply."

  validation {
    condition     = can(regex("^[0-9]{4}-[0-9]{2}-01T00:00:00Z$", var.start_date))
    error_message = "start_date must be the first day of a month in RFC3339 UTC format (YYYY-MM-01T00:00:00Z)."
  }
}

variable "alert_emails" {
  type        = string
  description = "Comma-separated list of email addresses receiving Azure consumption budget alerts."

  validation {
    condition     = length([for e in split(",", var.alert_emails) : trimspace(e) if trimspace(e) != ""]) > 0
    error_message = "alert_emails must contain at least one email address."
  }
}

variable "actual_threshold_percent" {
  type        = number
  default     = 50
  description = "Percentage of monthly budget (Actual spend) that triggers an alert."
}

variable "forecasted_threshold_percent" {
  type        = number
  default     = 100
  description = "Percentage of monthly budget (Forecasted spend) that triggers an alert."
}
