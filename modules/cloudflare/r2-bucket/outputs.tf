output "bucket_name" {
  description = "Name of the R2 bucket."
  value       = cloudflare_r2_bucket.this.name
}

output "s3_endpoint_url" {
  description = "Cloudflare R2 S3-compatible endpoint URL."
  value       = "https://${var.cloudflare_account_id}.r2.cloudflarestorage.com"
}

output "public_base_url" {
  description = "Public HTTPS base URL when custom_domain is configured (null for private buckets)."
  value       = var.custom_domain != null ? "https://${var.custom_domain}" : null
}
