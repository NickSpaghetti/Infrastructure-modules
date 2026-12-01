output "custom_domain_id" {
  description = "Resource ID of the Azure Container App custom domain binding (null until certificate is available)."
  value       = local.enabled ? azurerm_container_app_custom_domain.this[0].id : null
}

output "certificate_id" {
  description = "Resource ID of the Container Apps Environment certificate (null until certificate is available)."
  value       = local.enabled ? azurerm_container_app_environment_certificate.this[0].id : null
}

output "certificate_thumbprint" {
  description = "Thumbprint of the uploaded TLS certificate (null until certificate is available)."
  value       = local.enabled ? azurerm_container_app_environment_certificate.this[0].thumbprint : null
}

output "certificate_expiration_date" {
  description = "Expiration date of the uploaded TLS certificate (null until certificate is available)."
  value       = local.enabled ? azurerm_container_app_environment_certificate.this[0].expiration_date : null
}
