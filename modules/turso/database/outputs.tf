output "database_id" {
  description = "Turso database UUID."
  value       = turso_database.this.db_id
}

output "database_name" {
  description = "Turso database name."
  value       = turso_database.this.name
}

output "database_hostname" {
  description = "Turso database hostname."
  value       = turso_database.this.hostname
}

output "database_https_url" {
  description = "HTTPS Hrana v2 base URL for the Turso database."
  value       = "https://${turso_database.this.hostname}"
}

output "database_libsql_url" {
  description = "libsql:// connection URL for the Turso database."
  value       = "libsql://${turso_database.this.hostname}"
}

output "auth_token" {
  description = "Database-scoped Turso auth JWT."
  value       = turso_database_token.this.jwt
  sensitive   = true
}
