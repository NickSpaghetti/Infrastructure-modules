provider "turso" {
  api_token    = "replace-me"
  organization = "example-org"
}

module "db" {
  source = "../../../modules/turso/database"

  group_name     = "example-prod"
  primary_region = "iad"
  database_name  = "example-app-prod"
  size_limit     = "500mb"
}
