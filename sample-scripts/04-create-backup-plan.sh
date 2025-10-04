#!/bin/bash
# Create Backup Plan Script
# Creates a backup plan with schedule for all namespaces

# Create backup plan with schedule
gcloud backup-for-gke backup-plans create prod-backup-plan \
  --cluster=projects/PROJECT_ID/locations/us-central1/clusters/CLUSTER_NAME \
  --location=us-central1 \
  --all-namespaces \
  --include-volume-data \
  --include-secrets \
  --cron-schedule="0 */6 * * *" \
  --retention-days=30
