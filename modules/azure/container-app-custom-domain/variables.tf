variable "container_app_id" {
  type        = string
  description = "Resource ID of the Azure Container App to bind the custom domain to."
}

variable "container_app_environment_id" {
  type        = string
  description = "Resource ID of the Azure Container Apps Environment where the TLS certificate is uploaded."
}

variable "hostname" {
  type        = string
  description = "Custom domain FQDN to bind (must match the certificate CN/SAN and have its asuid.<hostname> TXT record live)."
}

variable "certificate_name" {
  type        = string
  description = "Azure Container Apps Environment certificate resource name."
}

variable "certificate_blob_base64" {
  type        = string
  sensitive   = true
  description = "Base64-encoded PKCS#12 (.pfx) certificate bundle containing leaf cert and private key."
}

variable "certificate_password" {
  type        = string
  sensitive   = true
  description = "Password protecting the PKCS#12 (.pfx) certificate bundle."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to the Container Apps Environment certificate."
}
