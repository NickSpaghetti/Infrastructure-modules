resource "turso_group" "this" {
  count = var.create_group ? 1 : 0

  name      = var.group_name
  primary   = var.primary_region
  locations = [var.primary_region]
}

resource "turso_database" "this" {
  name       = var.database_name
  group      = var.create_group ? turso_group.this[0].name : var.group_name
  size_limit = var.size_limit
}

data "turso_database_token" "this" {
  id            = turso_database.this.id
  authorization = var.token_authorization
  expiration    = var.token_expiration
}
