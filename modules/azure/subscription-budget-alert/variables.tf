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

variable "enable_kill_switch" {
  type        = bool
  default     = false
  description = "Deploy a Consumption Logic App + Action Group triggered at kill_switch_threshold_percent Actual spend to stop the listed Container Apps."
}

variable "kill_switch_threshold_percent" {
  type        = number
  default     = 100
  description = "Actual spend percentage that triggers the Container App kill-switch."
}

variable "kill_switch_resource_group_name" {
  type        = string
  default     = null
  description = "Resource group where the kill-switch Logic App and Action Group are created."
}

variable "kill_switch_location" {
  type        = string
  default     = "eastus"
  description = "Azure region for the Consumption Logic App."
}

variable "kill_switch_container_app_ids" {
  type        = map(string)
  default     = {}
  description = "Map of logical key -> Azure Container App resource ID to stop when the kill-switch fires."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to kill-switch Azure resources."
}
