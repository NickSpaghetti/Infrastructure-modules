resource "cloudflare_r2_bucket" "this" {
  account_id = var.cloudflare_account_id
  name       = var.bucket_name
  location   = var.location
}

resource "cloudflare_r2_custom_domain" "this" {
  count       = var.custom_domain != null ? 1 : 0
  account_id  = var.cloudflare_account_id
  bucket_name = cloudflare_r2_bucket.this.name
  domain      = var.custom_domain
  zone_id     = var.cloudflare_zone_id
  enabled     = true
  min_tls     = var.min_tls
}

locals {
  lifecycle_rules = concat(
    [
      {
        id      = "abort-incomplete-multipart"
        enabled = true
        conditions = {
          prefix = ""
        }
        abort_multipart_uploads_transition = {
          condition = {
            type    = "Age"
            max_age = var.abort_multipart_days * 86400
          }
        }
      }
    ],
    var.expire_objects_after_days != null ? [
      {
        id      = "expire-objects"
        enabled = true
        conditions = {
          prefix = ""
        }
        delete_objects_transition = {
          condition = {
            type    = "Age"
            max_age = var.expire_objects_after_days * 86400
          }
        }
      }
    ] : [],
  )
}

resource "cloudflare_r2_bucket_lifecycle" "this" {
  account_id  = var.cloudflare_account_id
  bucket_name = cloudflare_r2_bucket.this.name
  rules       = local.lifecycle_rules
}
