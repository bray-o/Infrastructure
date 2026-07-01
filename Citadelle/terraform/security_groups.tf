# ============================================================
# Citadelle — Additional Security Rules
# ============================================================

# --------------------------------------------------
# Redis Firewall — Only app and worker servers
# --------------------------------------------------
resource "digitalocean_firewall" "redis" {
  name = "mwendasoft-redis-${var.environment}"

  droplet_ids = [digitalocean_droplet.redis.id]

  inbound_rule {
    protocol         = "tcp"
    port_range       = "6379"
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
}

# --------------------------------------------------
# Internal Network — Allow all traffic between servers
# --------------------------------------------------
resource "digitalocean_firewall" "internal" {
  name = "mwendasoft-internal-${var.environment}"

  droplet_ids = concat(
    [digitalocean_droplet.database.id],
    digitalocean_droplet.database_replica[*].id,
    [digitalocean_droplet.redis.id],
    digitalocean_droplet.app[*].id,
    digitalocean_droplet.worker[*].id
  )

  inbound_rule {
    protocol    = "tcp"
    port_range  = "all"
    source_tags = ["mwendasoft"]
  }

  inbound_rule {
    protocol    = "udp"
    port_range  = "all"
    source_tags = ["mwendasoft"]
  }
}