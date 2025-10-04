#!/bin/bash
# Cross-Region Backup Configuration Script
# Backup plan with cross-region storage for disaster recovery

# Backup plan with cross-region storage
gcloud backup-for-gke backup-plans create dr-backup \
  --cluster=projects/PROJECT_ID/locations/us-central1/clusters/CLUSTER_NAME \
  --location=us-central1 \
  --all-namespaces \
  --include-volume-data \
  --backup-scope-allnamespaces \
  --cron-schedule="0 */6 * * *" \
  --retention-days=30
