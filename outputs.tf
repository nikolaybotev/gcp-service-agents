output "storage_service_identity" {
  description = "Service identity for Cloud Storage"
  value       = data.google_storage_project_service_account.storage.email_address
}

output "bigquery_service_identity" {
  description = "Service identity for BigQuery"
  value       = "service-${local.project_number}@gcp-sa-bigquery.iam.gserviceaccount.com"
}

output "dataflow_service_identity" {
  description = "Service identity for Dataflow"
  value       = "service-${local.project_number}@dataflow-service-producer-prod.iam.gserviceaccount.com"
}

output "compute_service_identity" {
  description = "Service identity for Compute Engine"
  value       = "service-${local.project_number}@compute-system.iam.gserviceaccount.com"
}

output "all_service_identities" {
  description = "All service identities"
  value = {
    storage = data.google_storage_project_service_account.storage.email_address
    bigquery = "service-${local.project_number}@gcp-sa-bigquery.iam.gserviceaccount.com"
    dataflow = "service-${local.project_number}@dataflow-service-producer-prod.iam.gserviceaccount.com"
    compute = "service-${local.project_number}@compute-system.iam.gserviceaccount.com"
  }
}
