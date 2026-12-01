provider "cloudflare" {}

module "media_bucket" {
  source = "../../../modules/cloudflare/r2-bucket"

  cloudflare_account_id = "00000000000000000000000000000000"
  bucket_name           = "example-media"
  custom_domain         = "media.example.com"
  cloudflare_zone_id    = "00000000000000000000000000000000"
}
