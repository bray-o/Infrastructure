# ============================================================
# Citadelle — Outputs
# Values available after Terraform provisions infrastructure.
# ============================================================

output "database_ip" {
  description = "PostgreSQL primary server IP"
  value       = digitalocean_droplet.database.ipv4_address
}

output "database_replica_ips" {
  description = "PostgreSQL replica server IPs"
  value       = digitalocean_droplet.database_replica[*].ipv4_address
}

output "redis_ip" {
  description = "Redis server IP"
  value       = digitalocean_droplet.redis.ipv4_address
}

output "app_ips" {
  description = "Application server IPs"
  value       = digitalocean_droplet.app[*].ipv4_address
}

output "worker_ips" {
  description = "Celery worker server IPs"
  value       = digitalocean_droplet.worker[*].ipv4_address
}