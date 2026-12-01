provider "cloudflare" {}

module "dns_edge" {
  source = "../../../modules/cloudflare/dns-edge"

  cloudflare_zone_id = "00000000000000000000000000000000"
  hostname           = "example.com"
  origin_hostname    = "origin.example.net"

  txt_records = {
    "verify.example.com" = "verification-token"
  }

  cache_bypass_headers = {
    "hx-request" = "true"
  }
}
