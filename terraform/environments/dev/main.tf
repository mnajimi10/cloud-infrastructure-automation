module "network" {
  source = "../../modules/network"

  vpc_name    = var.vpc_name
  subnet_name = var.subnet_name
  subnet_cidr = var.subnet_cidr
  region      = var.region
}

module "compute" {
  source = "../../modules/compute"

  vm_name      = "dataops-vm-dev"
  machine_type = "e2-micro"
  zone         = "europe-west1-b"

  network_id = module.network.vpc_id
  subnet_id  = module.network.subnet_id
}

module "iam" {
  source = "../../modules/iam"

  project_id  = var.project_id
  admin_email = var.admin_email

  github_repository_id      = var.github_repository_id
  terraform_service_account = var.terraform_service_account
}