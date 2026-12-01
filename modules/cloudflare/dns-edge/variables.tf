variable "cloudflare_zone_id" {
  type        = string
  description = "Cloudflare DNS Zone ID."
}

variable "hostname" {
  type        = string
  description = "Public hostname to route through Cloudflare (e.g. example.com or app.example.com)."
}

variable "origin_hostname" {
  type        = string
  description = "Origin target value for the DNS record (hostname for CNAME, IPv4 for A, IPv6 for AAAA)."
}

variable "origin_record_type" {
  type        = string
  default     = "CNAME"
  description = "DNS record type for the origin (CNAME, A, or AAAA)."

  validation {
    condition     = contains(["CNAME", "A", "AAAA"], var.origin_record_type)
    error_message = "origin_record_type must be CNAME, A, or AAAA."
  }
}

variable "proxied" {
  type        = bool
  default     = true
  description = "Whether traffic for hostname is proxied through Cloudflare Edge."
}

variable "txt_records" {
  type        = map(string)
  default     = {}
  description = "Optional map of TXT record name -> raw value (e.g. domain ownership verification records)."
}

variable "enable_origin_cache_rule" {
  type        = bool
  default     = true
  description = "Create a zone Edge Cache Rule that caches public responses respecting origin Cache-Control."
}

variable "cache_bypass_path_prefixes" {
  type        = list(string)
  default     = ["/admin", "/api/admin", "/healthz"]
  description = "Case-insensitive URL path prefixes excluded from the Edge Cache Rule."
}

variable "cache_bypass_headers" {
  type        = map(string)
  default     = {}
  description = "Optional map of lowercase request header name -> value that bypasses edge caching (e.g. { \"hx-request\" = \"true\" })."
}

variable "create_origin_ca_certificate" {
  type        = bool
  default     = false
  description = "Generate a Cloudflare Origin CA certificate and PKCS#12 (.pfx) bundle for origin TLS (Full Strict)."
}

variable "origin_ca_validity_days" {
  type        = number
  default     = 5475
  description = "Validity period in days for the Cloudflare Origin CA certificate (7, 30, 90, 365, 730, 1095, or 5475)."

  validation {
    condition     = contains([7, 30, 90, 365, 730, 1095, 5475], var.origin_ca_validity_days)
    error_message = "origin_ca_validity_days must be one of 7, 30, 90, 365, 730, 1095, or 5475."
  }
}
