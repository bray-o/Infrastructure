# ============================================================
# Citadelle — Variables
# ============================================================

variable "environment" {
  description = "Environment name (production, staging, development)"
  type        = string
  default     = "production"
}

variable "region" {
  description = "Cloud region for all resources"
  type        = string
  default     = "nyc3"
}

variable "ssh_key_name" {
  description = "Name of SSH key registered with cloud provider"
  type        = string
}

variable "admin_ips" {
  description = "IP addresses allowed to SSH into servers"
  type        = list(string)
  default     = ["0.0.0.0/0"]  # Restrict this in production
}

variable "db_size" {
  description = "Droplet size for PostgreSQL servers"
  type        = string
  default     = "s-2vcpu-4gb"
}

variable "db_replica_count" {
  description = "Number of read replicas"
  type        = number
  default     = 2
}

variable "redis_size" {
  description = "Droplet size for Redis server"
  type        = string
  default     = "s-1vcpu-2gb"
}

variable "app_count" {
  description = "Number of application servers"
  type        = number
  default     = 2
}

variable "app_size" {
  description = "Droplet size for application servers"
  type        = string
  default     = "s-2vcpu-4gb"
}

variable "worker_count" {
  description = "Number of Celery worker servers"
  type        = number
  default     = 2
}

variable "worker_size" {
  description = "Droplet size for worker servers"
  type        = string
  default     = "s-2vcpu-4gb"
}