output "budget_id" {
  description = "Resource ID of the Azure subscription consumption budget."
  value       = azurerm_consumption_budget_subscription.this.id
}
