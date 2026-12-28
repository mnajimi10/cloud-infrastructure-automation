terraform {
  backend "gcs" {
    bucket = "cloud-infra-automation-tfstate-946733964219"
    prefix = "environments/dev/state"
  }
}