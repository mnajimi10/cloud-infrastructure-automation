terraform {
  backend "gcs" {
    bucket                      = "cloud-infra-automation-tfstate-946733964219"
    prefix                      = "environments/dev/state"
    impersonate_service_account = "terraform-deployer@cloudinfrastructureautomation.iam.gserviceaccount.com"

  }
}