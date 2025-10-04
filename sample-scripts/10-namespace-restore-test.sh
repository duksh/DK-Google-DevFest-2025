#!/bin/bash
# Namespace Restore Test Script
# Creates a test cluster and restores a specific namespace to validate backup

# Create test cluster
gcloud container clusters create test-restore \
  --region=us-central1 \
  --enable-backup-restore

# Restore specific namespace
gcloud backup-for-gke restores create test-restore-1 \
  --backup=projects/PROJECT_ID/locations/us-central1/backupPlans/prod-backup-plan/backups/BACKUP_ID \
  --cluster=projects/PROJECT_ID/locations/us-central1/clusters/test-restore \
  --location=us-central1 \
  --namespaced-resource-restore-mode=delete-and-restore

# Validate
kubectl get all -n production
kubectl get pv
