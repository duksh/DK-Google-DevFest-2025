#!/bin/bash
# Label-Based Backup Selection Script
# Only backup workloads with backup=enabled label

# Only backup workloads with backup=enabled label
gcloud backup-for-gke backup-plans create critical-only \
  --cluster=projects/PROJECT_ID/locations/us-central1/clusters/CLUSTER_NAME \
  --location=us-central1 \
  --selected-applications="backup=enabled" \
  --include-volume-data \
  --cron-schedule="0 */2 * * *" \
  --retention-days=30
