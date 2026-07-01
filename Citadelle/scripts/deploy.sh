#!/bin/bash
# ============================================================
# Citadelle — Full Deployment Script
# Usage: ./deploy.sh [environment]
# ============================================================

set -e

ENVIRONMENT="${1:-production}"

echo "🏗️  Citadelle — Deploying ${ENVIRONMENT} environment..."
echo ""

# Terraform: Provision infrastructure
echo "📦 Terraform: Provisioning servers..."
cd terraform
terraform init -input=false
terraform apply -auto-approve -var="environment=${ENVIRONMENT}"
cd ..

# Generate Ansible inventory from Terraform outputs
echo "📋 Generating Ansible inventory..."
# In production, you'd parse terraform output here

# Ansible: Configure servers
echo "⚙️  Ansible: Configuring servers..."
cd ansible
ansible-playbook -i inventory/hosts.yml site.yml
cd ..

# Health check
echo ""
echo "🩺 Running health checks..."
python3 scripts/health_check.py

echo ""
echo "🏰 Citadelle — ${ENVIRONMENT} environment deployed successfully."