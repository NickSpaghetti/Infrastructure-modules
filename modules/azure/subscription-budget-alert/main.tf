locals {
  emails = [for e in split(",", var.alert_emails) : trimspace(e) if trimspace(e) != ""]
}

resource "azurerm_consumption_budget_subscription" "this" {
  name            = var.budget_name
  subscription_id = "/subscriptions/${var.subscription_id}"

  amount     = var.monthly_budget_usd
  time_grain = "Monthly"

  time_period {
    start_date = var.start_date
  }

  notification {
    enabled        = true
    threshold      = var.actual_threshold_percent
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Actual"
    contact_emails = local.emails
  }

  notification {
    enabled        = true
    threshold      = var.forecasted_threshold_percent
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Forecasted"
    contact_emails = local.emails
  }
}
