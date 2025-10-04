#!/bin/bash
# Namespace-Level Backups Script
# Creates separate backup plans for production and staging namespaces

# Production namespaces only (more frequent)
gcloud backup-for-gke backup-plans create prod-apps \
  --cluster=projects/PROJECT_ID/locations/us-central1/clusters/CLUSTER_NAME \
  --location=us-central1 \
  --selected-namespaces=production,api,database \
  --include-volume-data \
  --cron-schedule="0 */4 * * *" \
  --retention-days=14

# Staging (less frequent)
gcloud backup-for-gke backup-plans create staging-apps \
  --cluster=projects/PROJECT_ID/locations/us-central1/clusters/CLUSTER_NAME \
  --location=us-central1 \
  --selected-namespaces=staging \
  --include-volume-data \
  --cron-schedule="0 0 * * *" \
  --retention-days=7
