#!/bin/bash
# Backup with Encrypted Secrets Script
# Creates a backup plan with encrypted secrets using Cloud KMS

# Backup plan with encrypted secrets
gcloud backup-for-gke backup-plans create secure-backup \
  --cluster=CLUSTER_ID \
  --location=us-central1 \
  --include-secrets \
  --include-volume-data \
  --encryption-key=projects/PROJECT/locations/global/keyRings/KEYRING/cryptoKeys/KEY
