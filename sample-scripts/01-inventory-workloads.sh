#!/bin/bash
# Inventory GKE Workloads Script
# Lists all namespaces, persistent volumes, stateful workloads, and critical ConfigMaps/Secrets

# List all namespaces
kubectl get namespaces

# Identify persistent volumes
kubectl get pv

# Check stateful workloads
kubectl get statefulsets --all-namespaces

# Identify critical ConfigMaps/Secrets
kubectl get configmaps,secrets --all-namespaces
