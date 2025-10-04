# GKE Backup & Disaster Recovery - Sample Scripts

This directory contains all the scripts and configuration files referenced in the LinkedIn article "Your Kubernetes Cluster Is Resilient. Your Business Isn't. Here's Why."

## 📁 Directory Structure

### Bash Scripts (Shell)
1. **01-inventory-workloads.sh** - Lists all namespaces, PVs, stateful workloads, and critical resources
2. **02-estimate-pv-data.sh** - Calculates backup size requirements
3. **03-enable-backup-for-gke.sh** - Enables GKE Backup API and cluster backup-restore
4. **04-create-backup-plan.sh** - Creates a basic backup plan with schedule
5. **05-create-first-backup.sh** - Triggers an on-demand backup
6. **06-namespace-level-backups.sh** - Creates separate backup plans for different namespaces
7. **07-label-based-backup.sh** - Backup workloads based on labels
8. **08-create-secondary-cluster.sh** - Creates a DR cluster in a different region
9. **09-cross-region-backup.sh** - Configures cross-region backup
10. **10-namespace-restore-test.sh** - Tests namespace restore to validate backup
11. **11-cross-region-failover-test.sh** - Tests cross-region failover
12. **12-validate-backups.sh** - Validates backup status and age
13. **13-smart-retention-policies.sh** - Creates tiered backup plans (daily/weekly/monthly)
14. **14-budget-alerts.sh** - Sets up budget alerts and cost monitoring
15. **15-monthly-backup-test.sh** - Automated monthly restore test
16. **16-disaster-recovery-runbook.sh** - Executable DR runbook
17. **17-backup-with-encrypted-secrets.sh** - Backup with KMS-encrypted secrets
18. **18-cross-project-backup.sh** - Backup to different project for isolation
19. **19-tiered-environment-backups.sh** - Different frequencies for prod/staging/dev

### Infrastructure as Code
20. **20-gke-backup-terraform.tf** - Terraform configuration for GKE backup plans
21. **21-argocd-backup-plan.yaml** - ArgoCD application for GitOps
22. **22-github-actions-backup-test.yaml** - GitHub Actions workflow for automated testing
23. **23-prometheus-backup-alerts.yaml** - Prometheus alerts for backup monitoring
24. **24-storage-lifecycle-policy.json** - Cloud Storage lifecycle policy for cost optimization

### Advanced Features
25. **25-future-app-aware-backup.yaml** - Application-aware backups with Protected Applications (available now)
26. **26-future-policy-based-backup.yaml** - Label-based backup selection examples (available now)

## 🚀 Quick Start

### Prerequisites
- GKE cluster running
- `gcloud` CLI installed and authenticated
- `kubectl` configured for your cluster
- Appropriate IAM permissions

### Basic Setup (15 minutes)

```bash
# 1. Enable Backup for GKE
./03-enable-backup-for-gke.sh

# 2. Create backup plan
./04-create-backup-plan.sh

# 3. Create first backup
./05-create-first-backup.sh

# 4. Validate backup
./12-validate-backups.sh
```

### Testing Your Backup (30 minutes)

```bash
# Test namespace restore
./10-namespace-restore-test.sh

# Test cross-region failover
./11-cross-region-failover-test.sh
```

## 📝 Important Notes

### Before Running Scripts

1. **Replace placeholders** in scripts:
   - `PROJECT_ID` - Your GCP project ID
   - `CLUSTER_NAME` - Your GKE cluster name
   - `BACKUP_ID` - Specific backup ID (get from `gcloud backup-for-gke backups list`)
   - `BILLING_ACCOUNT_ID` - Your billing account ID
   - `SLACK_WEBHOOK_URL` - Your Slack webhook URL (if using notifications)

2. **Make scripts executable**:
   ```bash
   chmod +x *.sh
   ```

3. **Test in non-production first** - Always validate scripts in a test environment

### Cost Considerations

- **Backup storage**: ~$0.10/GB/month
- **Cross-region storage**: Additional egress charges may apply
- **Test clusters**: Remember to delete after testing to avoid charges

### Security Best Practices

- Never commit credentials to version control
- Use Cloud KMS for secret encryption
- Implement least-privilege IAM policies
- Rotate secrets after restore operations

## 🎯 Recommended Workflow

### Phase 1: Assessment (Week 1)
```bash
./01-inventory-workloads.sh
./02-estimate-pv-data.sh
```

### Phase 2: Implementation (Week 2)
```bash
./03-enable-backup-for-gke.sh
./04-create-backup-plan.sh
./05-create-first-backup.sh
./14-budget-alerts.sh
```

### Phase 3: Testing (Week 3)
```bash
./10-namespace-restore-test.sh
./11-cross-region-failover-test.sh
./12-validate-backups.sh
```

### Phase 4: Optimization (Week 4)
```bash
./13-smart-retention-policies.sh
./15-monthly-backup-test.sh
```

## 🔧 Troubleshooting

### Common Issues

**Issue**: Backup fails with "permission denied"
```bash
# Solution: Grant necessary IAM roles
gcloud projects add-iam-policy-binding PROJECT_ID \
  --member="serviceAccount:SERVICE_ACCOUNT" \
  --role="roles/gkebackup.admin"
```

**Issue**: Restore fails with "cluster not found"
```bash
# Solution: Verify cluster exists and is accessible
gcloud container clusters describe CLUSTER_NAME --region=REGION
```

**Issue**: Backup storage costs too high
```bash
# Solution: Implement lifecycle policies
# See: 24-storage-lifecycle-policy.json
```

## 📚 Additional Resources

- [GKE Backup for GKE Official Docs](https://cloud.google.com/kubernetes-engine/docs/add-on/backup-for-gke)
- [Velero Documentation](https://velero.io/docs/)
- [DevFest Mauritius 2025 Presentation](../DK-DevFest-2025-GKE-Backups.pdf)

## 🤝 Contributing

Found an issue or have an improvement? Please:
1. Test your changes thoroughly
2. Update documentation
3. Submit a pull request

## ⚠️ Disclaimer

These scripts are provided as examples from the DevFest Mauritius 2025 presentation. Always:
- Review and understand scripts before running
- Test in non-production environments first
- Adapt to your specific requirements
- Follow your organization's security policies

## 📧 Support

Questions or issues? Contact:
- LinkedIn: /in/duksh-koonjoobeeharry
- GitHub: @duksh

---

**Remember**: Untested backups are worthless. Test regularly! 🚀
