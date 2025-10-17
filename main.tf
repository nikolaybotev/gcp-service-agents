# Service Identity for Cloud Storage
resource "google_project_service_identity" "storage" {
  provider = google-beta
  service  = "storage.googleapis.com"
}

# Service Identity for BigQuery Storage API
resource "google_project_service_identity" "bigquery_storage" {
  provider = google-beta
  service  = "bigquery.googleapis.com"
}

# Service Identity for Dataflow
resource "google_project_service_identity" "dataflow" {
  provider = google-beta
  service  = "dataflow.googleapis.com"
}

# Service Identity for Compute Engine
resource "google_project_service_identity" "compute" {
  provider = google-beta
  service  = "compute.googleapis.com"
}
