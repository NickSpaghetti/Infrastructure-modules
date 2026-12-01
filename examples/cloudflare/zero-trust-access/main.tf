provider "cloudflare" {}

module "access" {
  source = "../../../modules/cloudflare/zero-trust-access"

  cloudflare_account_id = "00000000000000000000000000000000"
  policy_name           = "Allow Example Admin"
  allowed_emails        = ["owner@example.com"]

  applications = {
    admin = {
      name   = "Example Admin UI"
      domain = "example.com/admin"
    }
    api_admin = {
      name   = "Example Admin API"
      domain = "example.com/api/admin"
    }
  }
}
