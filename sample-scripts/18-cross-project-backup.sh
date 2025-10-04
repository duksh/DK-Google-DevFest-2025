#!/bin/bash
# Cross-Project Backup Script
# Backup to different project for blast radius isolation

# Backup to different project for blast radius isolation
gcloud backup-for-gke backup-plans create cross-project-backup \
  --cluster=projects/prod-project/locations/us-central1/clusters/prod-cluster \
  --location=us-central1 \
  --backup-project=backup-project-id \
  --all-namespaces
