#!/bin/bash
# Tiered Environment Backups Script
# Different backup frequencies for production, staging, and dev environments

# Production: Every 4 hours, 30-day retention
gcloud backup-for-gke backup-plans create prod-backup \
  --cron-schedule="0 */4 * * *" \
  --retention-days=30

# Staging: Daily, 7-day retention
gcloud backup-for-gke backup-plans create staging-backup \
  --cron-schedule="0 2 * * *" \
  --retention-days=7

# Dev: Weekly, 2-day retention
gcloud backup-for-gke backup-plans create dev-backup \
  --cron-schedule="0 2 * * 0" \
  --retention-days=2
