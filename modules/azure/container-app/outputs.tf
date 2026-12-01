output "resource_group_name" {
  description = "Name of the Azure Resource Group."
  value       = data.azurerm_resource_group.this.name
}

output "container_app_id" {
  description = "Resource ID of the Azure Container App."
  value       = azurerm_container_app.web.id
}

output "container_app_name" {
  description = "Name of the Azure Container App."
  value       = azurerm_container_app.web.name
}

output "container_app_fqdn" {
  description = "Default FQDN of the Azure Container App ingress."
  value       = azurerm_container_app.web.ingress[0].fqdn
}

output "container_app_environment_id" {
  description = "Resource ID of the Azure Container Apps Environment."
  value       = azurerm_container_app_environment.this.id
}

output "environment_static_ip" {
  description = "Static IP address of the Container Apps Environment (for apex A-record / managed cert binding)."
  value       = azurerm_container_app_environment.this.static_ip_address
}

output "custom_domain_verification_id" {
  description = "TXT ownership verification ID required for Azure Container Apps custom domain binding."
  value       = azurerm_container_app.web.custom_domain_verification_id
  sensitive   = true
}
