#!/bin/bash
# Estimate PV Data Size Script
# Calculates backup size requirements

# Estimate PV data
kubectl get pv -o custom-columns=NAME:.metadata.name,SIZE:.spec.capacity.storage

# Total YAML configurations (usually small, <100 MB)
kubectl get all --all-namespaces -o yaml | wc -c
