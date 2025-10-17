# GCP Service Agents Terraform Project

This Terraform project creates service identities for various Google Cloud Platform services.

## Services Included

- **Cloud Storage** (`storage.googleapis.com`)
- **BigQuery Storage API** (`bigquery.storageapis.com`)
- **Dataflow** (`dataflow.googleapis.com`)
- **Compute Engine** (`compute.googleapis.com`)

## Prerequisites

1. [Terraform](https://www.terraform.io/downloads.html) installed (>= 1.0)
2. [Google Cloud CLI](https://cloud.google.com/sdk/docs/install) installed and configured
3. A GCP project with the following APIs enabled:
   - Cloud Resource Manager API
   - Cloud Storage API
   - BigQuery Storage API
   - Dataflow API
   - Compute Engine API

## Setup

1. Clone or download this project
2. Copy `terraform.tfvars.example` to `terraform.tfvars`:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Edit `terraform.tfvars` and set your GCP project ID:
   ```hcl
   project_id = "your-gcp-project-id"
   ```

## Usage

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Review the planned changes:
   ```bash
   terraform plan
   ```

3. Apply the configuration:
   ```bash
   terraform apply
   ```

4. View the service identities:
   ```bash
   terraform output
   ```

## Outputs

The following outputs are available:

- `storage_service_identity`: Service identity for Cloud Storage
- `bigquery_storage_service_identity`: Service identity for BigQuery Storage API
- `dataflow_service_identity`: Service identity for Dataflow
- `compute_service_identity`: Service identity for Compute Engine
- `all_service_identities`: All service identities in a map

## Cleanup

To destroy all resources:
```bash
terraform destroy
```
