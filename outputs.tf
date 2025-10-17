output "storage_service_identity" {
  description = "Service identity for Cloud Storage"
  value       = google_project_service_identity.storage.email
}

output "bigquery_storage_service_identity" {
  description = "Service identity for BigQuery Storage API"
  value       = google_project_service_identity.bigquery_storage.email
}

output "dataflow_service_identity" {
  description = "Service identity for Dataflow"
  value       = google_project_service_identity.dataflow.email
}

output "compute_service_identity" {
  description = "Service identity for Compute Engine"
  value       = google_project_service_identity.compute.email
}

output "all_service_identities" {
  description = "All service identities"
  value = {
    storage        = google_project_service_identity.storage.email
    bigquery_storage = google_project_service_identity.bigquery_storage.email
    dataflow       = google_project_service_identity.dataflow.email
    compute        = google_project_service_identity.compute.email
  }
}
