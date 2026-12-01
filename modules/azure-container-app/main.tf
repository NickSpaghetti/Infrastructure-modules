locals {
  common_tags = merge(
    {
      project     = var.project_name
      environment = var.environment
      managed_by  = "opentofu"
    },
    var.tags,
  )
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.azure_region
  tags     = local.common_tags
}

resource "azurerm_log_analytics_workspace" "this" {
  name                = "law-${var.project_name}-${var.environment}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  daily_quota_gb      = 0.16 # Ingestion target (~5 GB/month); Azure daily cap can briefly overshoot
  tags                = local.common_tags
}

resource "azurerm_container_app_environment" "this" {
  name                       = "cae-${var.project_name}-${var.environment}"
  location                   = azurerm_resource_group.this.location
  resource_group_name        = azurerm_resource_group.this.name
  log_analytics_workspace_id = azurerm_log_analytics_workspace.this.id
  tags                       = local.common_tags
}

resource "azurerm_container_app" "web" {
  name                         = "ca-${var.project_name}-web-${var.environment}"
  container_app_environment_id = azurerm_container_app_environment.this.id
  resource_group_name          = azurerm_resource_group.this.name
  revision_mode                = "Single"
  tags                         = local.common_tags

  secret {
    name  = "turso-database-url"
    value = var.turso_database_url
  }

  secret {
    name  = "turso-auth-token"
    value = var.turso_auth_token
  }

  secret {
    name  = "cf-access-aud"
    value = var.cf_access_aud
  }

  secret {
    name  = "admin-api-token"
    value = var.admin_api_token
  }

  secret {
    name  = "r2-access-key-id"
    value = var.r2_access_key_id
  }

  secret {
    name  = "r2-secret-access-key"
    value = var.r2_secret_access_key
  }

  template {
    min_replicas = 0
    max_replicas = 1

    http_scale_rule {
      name                = "http-concurrency"
      concurrent_requests = "50"
    }

    container {
      name   = "web"
      image  = var.container_image
      cpu    = 0.25
      memory = "0.5Gi"

      env {
        name  = "ASPNETCORE_ENVIRONMENT"
        value = "Production"
      }

      env {
        name        = "TURSO_DATABASE_URL"
        secret_name = "turso-database-url"
      }

      env {
        name        = "TURSO_AUTH_TOKEN"
        secret_name = "turso-auth-token"
      }

      env {
        name  = "CF_ACCESS_TEAM_DOMAIN"
        value = var.cf_access_team_domain
      }

      env {
        name        = "CF_ACCESS_AUD"
        secret_name = "cf-access-aud"
      }

      env {
        name  = "CF_ACCESS_ALLOWED_EMAIL"
        value = var.cf_access_allowed_email
      }

      env {
        name        = "ADMIN_API_TOKEN"
        secret_name = "admin-api-token"
      }

      env {
        name  = "R2_ENDPOINT_URL"
        value = var.r2_endpoint_url
      }

      env {
        name  = "R2_BUCKET_NAME"
        value = var.r2_bucket_name
      }

      env {
        name        = "R2_ACCESS_KEY_ID"
        secret_name = "r2-access-key-id"
      }

      env {
        name        = "R2_SECRET_ACCESS_KEY"
        secret_name = "r2-secret-access-key"
      }

      env {
        name  = "R2_PUBLIC_BASE_URL"
        value = var.r2_public_base_url
      }

      env {
        name  = "R2_REGION"
        value = "auto"
      }

      liveness_probe {
        transport               = "HTTP"
        path                    = "/healthz"
        port                    = 8080
        initial_delay           = 2
        interval_seconds        = 30
        failure_count_threshold = 3
      }

      readiness_probe {
        transport        = "HTTP"
        path             = "/healthz"
        port             = 8080
        interval_seconds = 10
      }
    }
  }

  ingress {
    external_enabled           = true
    target_port                = 8080
    allow_insecure_connections = false

    dynamic "ip_security_restriction" {
      for_each = toset(var.allowed_ingress_cidrs)
      content {
        name             = "allow-${replace(replace(ip_security_restriction.value, "/", "-"), ":", "-")}"
        action           = "Allow"
        ip_address_range = ip_security_restriction.value
        description      = "Allow traffic from trusted edge CIDR"
      }
    }

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }
}

resource "azurerm_consumption_budget_resource_group" "this" {
  name              = "budget-${var.project_name}-${var.environment}"
  resource_group_id = azurerm_resource_group.this.id

  amount     = var.monthly_budget_usd
  time_grain = "Monthly"

  time_period {
    start_date = var.budget_start_date
  }

  notification {
    enabled        = true
    threshold      = 50
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Actual"
    contact_emails = [var.budget_alert_email]
  }

  notification {
    enabled        = true
    threshold      = 100
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Forecasted"
    contact_emails = [var.budget_alert_email]
  }
}
