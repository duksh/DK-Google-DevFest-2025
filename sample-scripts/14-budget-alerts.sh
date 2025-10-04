#!/bin/bash
# Budget Alerts and Cost Monitoring Script
# Creates budget alerts and sets up cost monitoring for backups

# Create budget alerts
gcloud billing budgets create backup-budget \
  --billing-account=BILLING_ACCOUNT_ID \
  --display-name="GKE Backup Budget" \
  --budget-amount=1000 \
  --threshold-rule=percent=80 \
  --threshold-rule=percent=100

# Set up cost monitoring
gcloud logging sinks create backup-cost-sink \
  storage.googleapis.com/backup-cost-logs \
  --log-filter='resource.type="gke_cluster" AND protoPayload.methodName:"gkebackup"'
