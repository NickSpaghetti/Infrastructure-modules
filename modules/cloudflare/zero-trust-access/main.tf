resource "cloudflare_zero_trust_access_policy" "this" {
  account_id = var.cloudflare_account_id
  name       = var.policy_name
  decision   = var.decision

  include = concat(
    [
      for addr in var.allowed_emails : {
        email = {
          email = addr
        }
      }
    ],
    [
      for dom in var.allowed_email_domains : {
        email_domain = {
          domain = dom
        }
      }
    ],
  )
}

resource "cloudflare_zero_trust_access_service_token" "smoke" {
  count      = var.create_service_token ? 1 : 0
  account_id = var.cloudflare_account_id
  name       = coalesce(var.service_token_name, "${var.policy_name} CI Smoke Token")
  duration   = var.service_token_duration
}

resource "cloudflare_zero_trust_access_policy" "service_auth" {
  count      = var.create_service_token ? 1 : 0
  account_id = var.cloudflare_account_id
  name       = "${var.policy_name} (Service Auth)"
  decision   = "non_identity"

  include = [
    {
      service_token = {
        token_id = cloudflare_zero_trust_access_service_token.smoke[0].id
      }
    }
  ]
}

locals {
  application_policies = concat(
    [
      {
        id         = cloudflare_zero_trust_access_policy.this.id
        precedence = 1
      }
    ],
    var.create_service_token ? [
      {
        id         = cloudflare_zero_trust_access_policy.service_auth[0].id
        precedence = 2
      }
    ] : [],
  )
}

resource "cloudflare_zero_trust_access_application" "this" {
  for_each = var.applications

  account_id       = var.cloudflare_account_id
  name             = each.value.name
  domain           = each.value.domain
  type             = each.value.type
  session_duration = each.value.session_duration

  policies = local.application_policies
}
