resource "cloudflare_r2_bucket" "this" {
  account_id = var.cloudflare_account_id
  name       = var.bucket_name
  location   = var.location

  lifecycle {
    prevent_destroy = true
  }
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

data "cloudflare_account_api_token_permission_groups_list" "r2_bucket_item_write" {
  count      = var.create_s3_credentials ? 1 : 0
  account_id = var.cloudflare_account_id
  name       = "Workers%20R2%20Storage%20Bucket%20Item%20Write"
  scope      = "com.cloudflare.edge.r2.bucket"
}

resource "cloudflare_account_token" "s3_rw" {
  count      = var.create_s3_credentials ? 1 : 0
  account_id = var.cloudflare_account_id
  name       = "${var.bucket_name}-s3-rw"

  policies = [
    {
      effect = "allow"
      permission_groups = [
        {
          id = data.cloudflare_account_api_token_permission_groups_list.r2_bucket_item_write[0].result[0].id
        }
      ]
      resources = jsonencode({
        "com.cloudflare.edge.r2.bucket.${var.cloudflare_account_id}_default_${cloudflare_r2_bucket.this.name}" = "*"
      })
    }
  ]
}
