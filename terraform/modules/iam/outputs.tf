output "admin_email" {
  value = var.admin_email
}

output "workload_identity_provider_name" {
  description = "Full resource name of GitHub OIDC provider"
  value       = google_iam_workload_identity_pool_provider.github.name
}