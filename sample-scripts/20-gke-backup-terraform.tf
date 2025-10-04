# Terraform Configuration for GKE Backup Plans
# terraform/gke-backup.tf

# NOTE: This file requires the following to be defined in your Terraform configuration:
# - var.region: The GCP region for your cluster (e.g., "us-central1")
# - google_container_cluster.primary: Your existing GKE cluster resource
#
# Example variables.tf:
# variable "region" {
#   description = "GCP region for GKE cluster"
#   type        = string
#   default     = "us-central1"
# }

resource "google_gke_backup_backup_plan" "production" {
  name     = "prod-backup-plan"
  cluster  = google_container_cluster.primary.id
  location = var.region

  backup_schedule {
    cron_schedule = "0 */6 * * *"
  }

  retention_policy {
    backup_delete_lock_days = 14
    backup_retain_days      = 30
  }

  backup_config {
    include_volume_data = true
    include_secrets     = true
    
    selected_namespaces {
      namespaces = ["production", "api", "database"]
    }
  }
}

resource "google_gke_backup_backup_plan" "weekly" {
  name     = "weekly-backup-plan"
  cluster  = google_container_cluster.primary.id
  location = var.region

  backup_schedule {
    cron_schedule = "0 2 * * 0"
  }

  retention_policy {
    backup_retain_days = 90
  }

  backup_config {
    include_volume_data = true
    include_secrets     = true
    all_namespaces      = true
  }
}
