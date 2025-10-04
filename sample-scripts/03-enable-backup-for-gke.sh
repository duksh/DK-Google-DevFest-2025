#!/bin/bash
# Enable Backup for GKE Script
# Enables the GKE Backup API and enables backup-restore on the cluster

# Enable Backup for GKE API
gcloud services enable gkebackup.googleapis.com

# Enable on existing cluster
gcloud container clusters update CLUSTER_NAME \
  --region=us-central1 \
  --enable-backup-restore
