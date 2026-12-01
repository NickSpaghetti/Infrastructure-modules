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

output "s3_access_key_id" {
  description = "Bucket-scoped R2 S3 Access Key ID (null when create_s3_credentials = false)."
  value       = var.create_s3_credentials ? cloudflare_account_token.s3_rw[0].id : null
  sensitive   = true
}

output "s3_secret_access_key" {
  description = "Bucket-scoped R2 S3 Secret Access Key (SHA-256 of token value; null when create_s3_credentials = false)."
  value       = var.create_s3_credentials ? sha256(cloudflare_account_token.s3_rw[0].value) : null
  sensitive   = true
}
