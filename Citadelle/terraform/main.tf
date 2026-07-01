# ============================================================
# Citadelle — Main Infrastructure Definition
# ============================================================
# Defines all servers for the MwendaSoft production environment.
# Run: terraform init && terraform apply
# ============================================================

terraform {
  required_version = ">= 1.0"
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

# --------------------------------------------------
# Database Server — PostgreSQL Primary
# --------------------------------------------------
resource "digitalocean_droplet" "database" {
  name     = "mwendasoft-db-${var.environment}"
  size     = var.db_size
  region   = var.region
  image    = "ubuntu-22-04-x64"
  ssh_keys = [data.digitalocean_ssh_key.mwendasoft.id]

  tags = ["mwendasoft", var.environment, "database"]
}

# --------------------------------------------------
# Database Replicas — PostgreSQL Standby Servers
# --------------------------------------------------
resource "digitalocean_droplet" "database_replica" {
  count    = var.db_replica_count
  name     = "mwendasoft-db-replica-${var.environment}-${count.index}"
  size     = var.db_size
  region   = var.region
  image    = "ubuntu-22-04-x64"
  ssh_keys = [data.digitalocean_ssh_key.mwendasoft.id]

  tags = ["mwendasoft", var.environment, "database", "replica"]
}

# --------------------------------------------------
# Redis Server — Cache and Message Broker
# --------------------------------------------------
resource "digitalocean_droplet" "redis" {
  name     = "mwendasoft-redis-${var.environment}"
  size     = var.redis_size
  region   = var.region
  image    = "ubuntu-22-04-x64"
  ssh_keys = [data.digitalocean_ssh_key.mwendasoft.id]

  tags = ["mwendasoft", var.environment, "redis"]
}

# --------------------------------------------------
# Application Servers — Django/Flask via Gunicorn
# --------------------------------------------------
resource "digitalocean_droplet" "app" {
  count    = var.app_count
  name     = "mwendasoft-app-${var.environment}-${count.index}"
  size     = var.app_size
  region   = var.region
  image    = "ubuntu-22-04-x64"
  ssh_keys = [data.digitalocean_ssh_key.mwendasoft.id]

  tags = ["mwendasoft", var.environment", "app"]
}

# --------------------------------------------------
# Celery Workers — Background Task Processing
# --------------------------------------------------
resource "digitalocean_droplet" "worker" {
  count    = var.worker_count
  name     = "mwendasoft-worker-${var.environment}-${count.index}"
  size     = var.worker_size
  region   = var.region
  image    = "ubuntu-22-04-x64"
  ssh_keys = [data.digitalocean_ssh_key.mwendasoft.id]

  tags = ["mwendasoft", var.environment, "worker"]
}

# --------------------------------------------------
# SSH Key — For accessing all servers
# --------------------------------------------------
data "digitalocean_ssh_key" "mwendasoft" {
  name = var.ssh_key_name
}

# --------------------------------------------------
# Firewall — Database access
# --------------------------------------------------
resource "digitalocean_firewall" "database" {
  name = "mwendasoft-database-${var.environment}"

  droplet_ids = concat(
    [digitalocean_droplet.database.id],
    digitalocean_droplet.database_replica[*].id
  )

  inbound_rule {
    protocol         = "tcp"
    port_range       = "5432"
    source_addresses = [for app in digitalocean_droplet.app : app.ipv4_address]
    source_addresses = concat(
      [for app in digitalocean_droplet.app : app.ipv4_address],
      [for worker in digitalocean_droplet.worker : worker.ipv4_address]
    )
  }

  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = var.admin_ips
  }

  outbound_rule {
    protocol              = "tcp"
    port_range            = "all"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}

# --------------------------------------------------
# Firewall — Web access
# --------------------------------------------------
resource "digitalocean_firewall" "web" {
  name = "mwendasoft-web-${var.environment}"

  droplet_ids = digitalocean_droplet.app[*].id

  inbound_rule {
    protocol         = "tcp"
    port_range       = "80"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  inbound_rule {
    protocol         = "tcp"
    port_range       = "443"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = var.admin_ips
  }

  outbound_rule {
    protocol              = "tcp"
    port_range            = "all"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}