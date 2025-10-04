#!/bin/bash
# Create First Backup Script
# Triggers an on-demand backup immediately

# Trigger on-demand backup
gcloud backup-for-gke backups create initial-backup \
  --backup-plan=prod-backup-plan \
  --location=us-central1
