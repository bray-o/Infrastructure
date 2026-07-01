# Citadelle

**Infrastructure as Code for Resilient Systems**

Citadelle is a collection of Terraform and Ansible configurations that provision and configure the complete MwendaSoft production environment. PostgreSQL with replication. Redis with Sentinel. Nginx reverse proxy. Celery workers. Application servers. Backups. Monitoring. All defined in code — repeatable, version-controlled, and self-documenting.

---

## Why Citadelle

When servers are configured manually, they become unique snowflakes. When one crashes, you can't rebuild it because the knowledge of how it was set up lived in someone's head. Citadelle fixes this. Every server is defined in code. Rebuilding is one command. Knowledge belongs to the team, not to any individual.

A citadelle is a fortified stronghold. Your infrastructure should be one too.

---

## Quick Start

```bash
# Provision and configure everything
./scripts/deploy.sh production

# Verify everything is running
./scripts/health_check.py

# Reconfigure a specific service
cd ansible && ansible-playbook -i inventory/hosts.yml roles/postgresql/tasks/main.yml
```

---

What It Manages

· PostgreSQL — Primary with streaming replication and automated failover
· Redis — High-availability with Sentinel automatic master election
· Nginx — Reverse proxy, SSL termination, load balancing
· Celery — Background task processing with multiple queues
· Application servers — Gunicorn with environment-specific configs
· Firewall rules — Security groups, IP whitelisting
· Backups — Automated dumps with WAL archiving
· Monitoring — Prometheus exporters on every server

---

Requirements

· Terraform
· Ansible
· Access to a cloud provider (AWS, DigitalOcean, or any supported provider)
· SSH keys configured

---

The Philosophy

If a server dies, rebuild it. If you need staging, recreate it. If disaster strikes, recover it. If someone leaves, the knowledge remains.

Everything is codified, repeatable, and defendable. That's infrastructure as code. That's Citadelle.

---

Built by Brian Ogolla Oduor — Backend Engineer & Systems Architect at MwendaSoft

