resource "azurerm_container_app_environment_certificate" "this" {
  name                         = var.certificate_name
  container_app_environment_id = var.container_app_environment_id
  certificate_blob_base64      = var.certificate_blob_base64
  certificate_password         = var.certificate_password
  tags                         = var.tags

  lifecycle {
    create_before_destroy = true
  }
}

resource "azurerm_container_app_custom_domain" "this" {
  name                                     = var.hostname
  container_app_id                         = var.container_app_id
  container_app_environment_certificate_id = azurerm_container_app_environment_certificate.this.id
  certificate_binding_type                 = "SniEnabled"
}
