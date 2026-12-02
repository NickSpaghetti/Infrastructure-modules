variable "subscription_id" {
  type        = string
  description = "Azure Subscription ID (GUID) to scope the monthly budget alert to."
}

variable "budget_name" {
  type        = string
  description = "Name of the Azure subscription consumption budget."
}

variable "monthly_budget_usd" {
  type        = number
  default     = 10
  description = "Monthly spending budget in USD."
}

variable "alert_emails" {
  type        = string
  description = "Comma-separated list of alert email addresses."
}

variable "start_date" {
  type        = string
  default     = "2026-12-01T00:00:00Z"
  description = "First day of the month (UTC ISO-8601) when the budget starts."
}

variable "actual_threshold_percent" {
  type        = number
  default     = 50
  description = "Alert percentage for actual monthly spend."
}

variable "forecasted_threshold_percent" {
  type        = number
  default     = 100
  description = "Alert percentage for forecasted monthly spend."
}
