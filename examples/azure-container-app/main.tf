provider "azurerm" {
  features {}
}

module "app" {
  source = "../../modules/azure-container-app"

  project_name            = "example-app"
  environment             = "prod"
  azure_region            = "eastus2"
  container_image         = "ghcr.io/example/app:v0.1.0"
  budget_alert_email      = "ops@example.com"
  budget_start_date       = "2026-12-01T00:00:00Z"
  turso_database_url      = "https://example.turso.io"
  turso_auth_token        = "replace-me"
  cf_access_team_domain   = "example.cloudflareaccess.com"
  cf_access_aud           = "replace-me"
  cf_access_allowed_email = "owner@example.com"
  admin_api_token         = "replace-me"
  r2_endpoint_url         = "https://account-id.r2.cloudflarestorage.com"
  r2_bucket_name          = "example-media"
  r2_access_key_id        = "replace-me"
  r2_secret_access_key    = "replace-me"
  r2_public_base_url      = "https://media.example.com"
}
