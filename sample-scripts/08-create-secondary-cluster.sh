#!/bin/bash
# Create Secondary DR Cluster Script
# Creates a disaster recovery cluster in a different region

# Create cluster in different region
gcloud container clusters create CLUSTER_NAME-dr \
  --region=us-east1 \
  --enable-backup-restore \
  --num-nodes=3
