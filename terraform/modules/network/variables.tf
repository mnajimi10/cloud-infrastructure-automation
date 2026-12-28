variable "vpc_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet IP address range"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}