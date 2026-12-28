# Terraform deployment service account

resource "google_service_account" "terraform_deployer" {
  account_id   = "terraform-deployer"
  display_name = "Terraform Deployer"

  description = "Service account for infrastructure automation"
}

# Permissions for Terraform

resource "google_project_iam_member" "compute_admin" {
  project = var.project_id
  role    = "roles/compute.admin"
  member  = "serviceAccount:${google_service_account.terraform_deployer.email}"
}

resource "google_project_iam_member" "iam_admin" {
  project = var.project_id
  role    = "roles/resourcemanager.projectIamAdmin"
  member  = "serviceAccount:${google_service_account.terraform_deployer.email}"
}

resource "google_project_iam_member" "network_admin" {
  project = var.project_id
  role    = "roles/compute.networkAdmin"
  member  = "serviceAccount:${google_service_account.terraform_deployer.email}"
}

resource "google_project_iam_member" "storage_admin" {
  project = var.project_id
  role    = "roles/storage.admin"
  member  = "serviceAccount:${google_service_account.terraform_deployer.email}"
}

# Allow personal Google account to impersonate service account

resource "google_service_account_iam_member" "terraform_impersonation" {
  service_account_id = google_service_account.terraform_deployer.name

  role   = "roles/iam.serviceAccountTokenCreator"
  member = "user:${var.terraform_admin_email}"
}

# Terraform remote state bucket

resource "google_storage_bucket" "terraform_state" {
  name                        = var.state_bucket_name
  location                    = "EUROPE-WEST1"
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  public_access_prevention = "enforced"

  lifecycle {
    prevent_destroy = true
  }
}

