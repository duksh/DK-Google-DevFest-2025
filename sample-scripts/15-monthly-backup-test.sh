#!/bin/bash
# Monthly Backup Test Script
# Automated monthly restore test to validate backups

echo "Starting monthly backup restore test..."

# Create test cluster
gcloud container clusters create test-cluster-$(date +%Y%m%d) \
  --region=us-central1 \
  --enable-backup-restore \
  --num-nodes=2

# Restore latest backup
BACKUP_ID=$(gcloud backup-for-gke backups list \
  --backup-plan=prod-backup-plan \
  --location=us-central1 \
  --format="value(name)" \
  --sort-by="~createTime" \
  --limit=1)

gcloud backup-for-gke restores create monthly-test \
  --backup=$BACKUP_ID \
  --cluster=test-cluster-$(date +%Y%m%d) \
  --location=us-central1

# Validate restore
kubectl wait --for=condition=Ready pods --all --all-namespaces --timeout=300s

# Run smoke tests
./scripts/smoke-tests.sh

# Report results
if [ $? -eq 0 ]; then
  echo "✅ Monthly backup test: PASSED"
  # Send success notification
else
  echo "❌ Monthly backup test: FAILED"
  # Send alert to on-call
  exit 1
fi

# Cleanup
gcloud container clusters delete test-cluster-$(date +%Y%m%d) \
  --region=us-central1 \
  --quiet
