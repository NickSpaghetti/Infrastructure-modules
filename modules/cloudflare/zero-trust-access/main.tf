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

resource "cloudflare_zero_trust_access_application" "this" {
  for_each = var.applications

  account_id       = var.cloudflare_account_id
  name             = each.value.name
  domain           = each.value.domain
  type             = each.value.type
  session_duration = each.value.session_duration

  policies = [
    {
      id         = cloudflare_zero_trust_access_policy.this.id
      precedence = 1
    }
  ]
}
