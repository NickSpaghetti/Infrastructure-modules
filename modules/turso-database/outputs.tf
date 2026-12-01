output "database_id" {
  description = "Turso database ID."
  value       = turso_database.this.id
}

output "database_name" {
  description = "Turso database name."
  value       = turso_database.this.name
}

output "database_hostname" {
  description = "Turso database DNS hostname."
  value       = turso_database.this.database.hostname
}

output "database_https_url" {
  description = "Turso Hrana v2 HTTPS URL for application and migration clients."
  value       = "https://${turso_database.this.database.hostname}"
}

output "auth_token" {
  description = "Full-access JWT authentication token for the Turso database."
  value       = data.turso_database_token.this.jwt
  sensitive   = true
}
