resource "turso_database" "this" {
  organization_name = var.organization_name
  group             = var.group_name
  name              = var.database_name

  lifecycle {
    prevent_destroy = true
  }
}

resource "turso_database_token" "this" {
  organization_name = var.organization_name
  database_name     = turso_database.this.name
  authorization     = var.token_authorization
  expiration        = var.token_expiration
}
