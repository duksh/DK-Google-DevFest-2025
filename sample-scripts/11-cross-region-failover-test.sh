#!/bin/bash
# Cross-Region Failover Test Script
# Restores backup to DR cluster and updates load balancer

# Restore to DR cluster
gcloud backup-for-gke restores create dr-test \
  --backup=projects/PROJECT_ID/locations/us-central1/backupPlans/dr-backup/backups/BACKUP_ID \
  --cluster=projects/PROJECT_ID/locations/us-east1/clusters/CLUSTER_NAME-dr \
  --location=us-east1

# Update DNS/Load Balancer to point to DR cluster
gcloud compute forwarding-rules update RULE_NAME \
  --backend-service=dr-backend-service

# Test application functionality
curl https://your-app.com/health
