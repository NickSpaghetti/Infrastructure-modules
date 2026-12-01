provider "azurerm" {
  features {}
}

module "app" {
  source = "../../../modules/azure/container-app"

  project_name       = "example-app"
  environment        = "prod"
  azure_region       = "eastus2"
  container_image    = "ghcr.io/example/app:v0.1.0"
  budget_alert_email = "ops@example.com"
  budget_start_date  = "2026-12-01T00:00:00Z"

  env_vars = {
    ASPNETCORE_ENVIRONMENT = "Production"
  }

  secrets = {
    DATABASE_URL = "https://example.db"
    API_TOKEN    = "replace-me"
  }
}
