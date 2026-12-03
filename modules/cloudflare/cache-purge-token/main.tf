data "cloudflare_account_api_token_permission_groups_list" "cache_purge" {
  account_id = var.cloudflare_account_id
  name       = "Cache%20Purge"
  scope      = "com.cloudflare.api.account.zone"
}

resource "cloudflare_account_token" "cache_purge" {
  account_id = var.cloudflare_account_id
  name       = var.token_name

  policies = [
    {
      effect = "allow"
      permission_groups = [
        {
          id = data.cloudflare_account_api_token_permission_groups_list.cache_purge.result[0].id
        }
      ]
      resources = jsonencode({
        "com.cloudflare.api.account.zone.${var.cloudflare_zone_id}" = "*"
      })
    }
  ]
}
