output "custom_domain_id" {
  description = "Resource ID of the Azure Container App custom domain binding."
  value       = azurerm_container_app_custom_domain.this.id
}

output "certificate_id" {
  description = "Resource ID of the Container Apps Environment certificate."
  value       = azurerm_container_app_environment_certificate.this.id
}

output "certificate_thumbprint" {
  description = "Thumbprint of the uploaded TLS certificate."
  value       = azurerm_container_app_environment_certificate.this.thumbprint
}

output "certificate_expiration_date" {
  description = "Expiration date of the uploaded TLS certificate."
  value       = azurerm_container_app_environment_certificate.this.expiration_date
}
