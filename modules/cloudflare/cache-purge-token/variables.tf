variable "cloudflare_account_id" {
  description = "Cloudflare Account ID owning the API token."
  type        = string
}

variable "cloudflare_zone_id" {
  description = "Cloudflare Zone ID the Cache Purge token is restricted to."
  type        = string
}

variable "token_name" {
  description = "Display name for the zone-scoped Cache Purge API token."
  type        = string
}
