provider "cloudflare" {}

module "site" {
  source = "../../modules/cloudflare-site"

  cloudflare_account_id         = "00000000000000000000000000000000"
  cloudflare_zone_id            = "00000000000000000000000000000000"
  custom_domain                 = "example.com"
  media_subdomain               = "media"
  media_bucket_name             = "example-media"
  container_app_fqdn            = "ca-example-web-prod.eastus2.azurecontainerapps.io"
  custom_domain_verification_id = "00000000000000000000000000000000"
  admin_allowed_email           = "owner@example.com"
}
