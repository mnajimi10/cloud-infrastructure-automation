output "terraform_service_account_email" {
  value = google_service_account.terraform_deployer.email
}

output "terraform_state_bucket" {
  value = google_storage_bucket.terraform_state.name
}