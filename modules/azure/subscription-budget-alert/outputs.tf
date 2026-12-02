output "budget_id" {
  description = "Resource ID of the Azure subscription consumption budget."
  value       = azurerm_consumption_budget_subscription.this.id
}

output "kill_switch_logic_app_id" {
  description = "Resource ID of the kill-switch Consumption Logic App (null when enable_kill_switch = false)."
  value       = var.enable_kill_switch ? azurerm_logic_app_workflow.kill_switch[0].id : null
}

output "kill_switch_action_group_id" {
  description = "Resource ID of the kill-switch Monitor Action Group (null when enable_kill_switch = false)."
  value       = var.enable_kill_switch ? azurerm_monitor_action_group.kill_switch[0].id : null
}
