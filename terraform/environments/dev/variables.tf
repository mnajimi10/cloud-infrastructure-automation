variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "terraform_service_account" {
  type = string
}

variable "vpc_name" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "admin_email" {
  type = string
}

variable "github_repository_id" {
  description = "GitHub repository numeric ID"
  type        = string
}