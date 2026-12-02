locals {
  emails      = [for e in split(",", var.alert_emails) : trimspace(e) if trimspace(e) != ""]
  common_tags = merge({ managed_by = "opentofu" }, var.tags)
}

resource "azurerm_logic_app_workflow" "kill_switch" {
  count               = var.enable_kill_switch ? 1 : 0
  name                = "la-${var.budget_name}-kill-switch"
  location            = var.kill_switch_location
  resource_group_name = var.kill_switch_resource_group_name
  tags                = local.common_tags

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_logic_app_trigger_http_request" "budget_alert" {
  count        = var.enable_kill_switch ? 1 : 0
  name         = "budget_threshold_trigger"
  logic_app_id = azurerm_logic_app_workflow.kill_switch[0].id
  schema       = "{}"
}

resource "azurerm_logic_app_action_custom" "stop_container_app" {
  for_each     = var.enable_kill_switch ? var.kill_switch_container_app_ids : {}
  name         = "stop_${replace(each.key, "-", "_")}"
  logic_app_id = azurerm_logic_app_workflow.kill_switch[0].id

  body = jsonencode({
    type = "Http"
    inputs = {
      method = "POST"
      uri    = "https://management.azure.com${each.value}/stop?api-version=2024-03-01"
      authentication = {
        type     = "ManagedServiceIdentity"
        audience = "https://management.azure.com/"
      }
    }
    runAfter = {}
  })
}

resource "azurerm_role_assignment" "kill_switch_stop" {
  for_each             = var.enable_kill_switch ? var.kill_switch_container_app_ids : {}
  scope                = each.value
  role_definition_name = "Contributor"
  principal_id         = azurerm_logic_app_workflow.kill_switch[0].identity[0].principal_id
}

resource "azurerm_monitor_action_group" "kill_switch" {
  count               = var.enable_kill_switch ? 1 : 0
  name                = "ag-${var.budget_name}-kill-switch"
  resource_group_name = var.kill_switch_resource_group_name
  short_name          = "budgetkill"
  tags                = local.common_tags

  logic_app_receiver {
    name                    = "stop-container-apps"
    resource_id             = azurerm_logic_app_workflow.kill_switch[0].id
    callback_url            = azurerm_logic_app_trigger_http_request.budget_alert[0].callback_url
    use_common_alert_schema = true
  }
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

  dynamic "notification" {
    for_each = var.enable_kill_switch ? [1] : []
    content {
      enabled        = true
      threshold      = var.kill_switch_threshold_percent
      operator       = "GreaterThanOrEqualTo"
      threshold_type = "Actual"
      contact_emails = local.emails
      contact_groups = [azurerm_monitor_action_group.kill_switch[0].id]
    }
  }
}
