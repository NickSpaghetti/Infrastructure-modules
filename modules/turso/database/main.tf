resource "turso_group" "this" {
  name      = var.group_name
  primary   = var.primary_region
  locations = [var.primary_region]
}

resource "turso_database" "this" {
  name       = var.database_name
  group      = turso_group.this.name
  size_limit = var.size_limit
}

data "turso_database_token" "this" {
  id            = turso_database.this.id
  authorization = var.token_authorization
  expiration    = var.token_expiration
}
