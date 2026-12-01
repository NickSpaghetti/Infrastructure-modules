output "budget_id" {
  description = "Resource ID of the Azure Resource Group consumption budget."
  value       = azurerm_consumption_budget_resource_group.this.id
}
