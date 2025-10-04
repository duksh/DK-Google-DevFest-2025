#!/bin/bash
# Smart Retention Policies Script
# Creates tiered backup plans with different retention periods
# Daily: Keep 7 days
# Weekly: Keep 4 weeks
# Monthly: Keep 12 months

# Create tiered backup plans
gcloud backup-for-gke backup-plans create daily-backup \
  --cron-schedule="0 2 * * *" \
  --retention-days=7

gcloud backup-for-gke backup-plans create weekly-backup \
  --cron-schedule="0 2 * * 0" \
  --retention-days=28

gcloud backup-for-gke backup-plans create monthly-backup \
  --cron-schedule="0 2 1 * *" \
  --retention-days=365
