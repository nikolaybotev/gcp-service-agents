# Enable required Google Cloud services
resource "google_project_service" "storage" {
  project = var.project_id
  service = "storage.googleapis.com"
}

resource "google_project_service" "bigquery" {
  project = var.project_id
  service = "bigquery.googleapis.com"
}

resource "google_project_service" "dataflow" {
  project = var.project_id
  service = "dataflow.googleapis.com"
}

resource "google_project_service" "compute" {
  project = var.project_id
  service = "compute.googleapis.com"
}

# Get current project information
data "google_project" "current" {
  project_id = var.project_id
}

# Get storage service account
data "google_storage_project_service_account" "storage" {
  project = var.project_id
  depends_on = [google_project_service.storage]
}

# Local variables for service identities
locals {
  project_number = data.google_project.current.number
}
