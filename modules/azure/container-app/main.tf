locals {
  common_tags = merge(
    {
      project     = var.project_name
      environment = var.environment
      managed_by  = "opentofu"
    },
    var.tags,
  )

  # Azure Container App secret names must be lowercase alphanumeric + hyphens
  secret_refs = {
    for env_name, val in var.secrets : env_name => {
      secret_name = lower(replace(env_name, "_", "-"))
      value       = val
    }
  }
}

data "azurerm_resource_group" "this" {
  name = "rg-${var.project_name}-${var.environment}"
}

resource "azurerm_log_analytics_workspace" "this" {
  name                = "law-${var.project_name}-${var.environment}"
  location            = data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days
  daily_quota_gb      = var.log_daily_quota_gb
  tags                = local.common_tags
}

resource "azurerm_container_app_environment" "this" {
  name                       = "cae-${var.project_name}-${var.environment}"
  location                   = data.azurerm_resource_group.this.location
  resource_group_name        = data.azurerm_resource_group.this.name
  log_analytics_workspace_id = azurerm_log_analytics_workspace.this.id
  tags                       = local.common_tags
}

resource "azurerm_container_app" "web" {
  name                         = "ca-${var.project_name}-web-${var.environment}"
  container_app_environment_id = azurerm_container_app_environment.this.id
  resource_group_name          = data.azurerm_resource_group.this.name
  revision_mode                = "Single"
  tags                         = local.common_tags

  dynamic "secret" {
    for_each = local.secret_refs
    content {
      name  = secret.value.secret_name
      value = secret.value.value
    }
  }

  template {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas

    http_scale_rule {
      name                = "http-concurrency"
      concurrent_requests = tostring(var.http_concurrent_requests)
    }

    container {
      name   = "web"
      image  = var.container_image
      cpu    = var.cpu
      memory = var.memory

      dynamic "env" {
        for_each = var.env_vars
        content {
          name  = env.key
          value = env.value
        }
      }

      dynamic "env" {
        for_each = local.secret_refs
        content {
          name        = env.key
          secret_name = env.value.secret_name
        }
      }

      liveness_probe {
        transport               = "HTTP"
        path                    = var.health_check_path
        port                    = var.target_port
        initial_delay           = 2
        interval_seconds        = 30
        failure_count_threshold = 3
      }

      readiness_probe {
        transport        = "HTTP"
        path             = var.health_check_path
        port             = var.target_port
        interval_seconds = 10
      }
    }
  }

  ingress {
    external_enabled           = var.external_ingress
    target_port                = var.target_port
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
  count             = var.enable_budget ? 1 : 0
  name              = "budget-${var.project_name}-${var.environment}"
  resource_group_id = data.azurerm_resource_group.this.id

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
    contact_emails = [for e in split(",", var.budget_alert_email) : trimspace(e) if trimspace(e) != ""]
  }

  notification {
    enabled        = true
    threshold      = 100
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Forecasted"
    contact_emails = [for e in split(",", var.budget_alert_email) : trimspace(e) if trimspace(e) != ""]
  }
}
