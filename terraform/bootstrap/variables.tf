variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
}

variable "region" {
  description = "Default Google Cloud region"
  type        = string
  default     = "europe-west1"
}

variable "terraform_admin_email" {
  description = "Google account authorized to impersonate Terraform"
  type        = string
}

variable "state_bucket_name" {
  description = "Globally unique GCS bucket name"
  type        = string
}