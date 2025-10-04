#!/bin/bash
# Backup Validation Script
# Checks the latest backup status and age

BACKUP_PLAN="prod-backup-plan"
LOCATION="us-central1"

# Check latest backup
LATEST_BACKUP=$(gcloud backup-for-gke backups list \
  --backup-plan=$BACKUP_PLAN \
  --location=$LOCATION \
  --format="value(name)" \
  --sort-by="~createTime" \
  --limit=1)

if [ -z "$LATEST_BACKUP" ]; then
  echo "❌ ERROR: No backups found!"
  exit 1
fi

# Check backup age
BACKUP_TIME=$(gcloud backup-for-gke backups describe $LATEST_BACKUP \
  --backup-plan=$BACKUP_PLAN \
  --location=$LOCATION \
  --format="value(createTime)")

echo "✅ Latest backup: $LATEST_BACKUP"
echo "✅ Created: $BACKUP_TIME"

# Check backup state
STATE=$(gcloud backup-for-gke backups describe $LATEST_BACKUP \
  --backup-plan=$BACKUP_PLAN \
  --location=$LOCATION \
  --format="value(state)")

if [ "$STATE" = "SUCCEEDED" ]; then
  echo "✅ Backup state: SUCCEEDED"
else
  echo "❌ ERROR: Backup state: $STATE"
  exit 1
fi
