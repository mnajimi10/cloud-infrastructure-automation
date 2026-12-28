variable "project_id" {
  type = string
}

variable "admin_email" {
  type = string
}

variable "github_repository_id" {
  description = "Immutable GitHub repository ID"
  type        = string
}

variable "terraform_service_account" {
  description = "Terraform deployer service account email"
  type        = string
}