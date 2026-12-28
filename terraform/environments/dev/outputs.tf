output "vpc_id" {
  value = module.network.vpc_id
}

output "vpc_name" {
  value = module.network.vpc_name
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "subnet_name" {
  value = module.network.subnet_name
}

output "vm_name" {
  value = module.compute.vm_name
}

output "vm_internal_ip" {
  value = module.compute.vm_internal_ip
}

output "vm_zone" {
  value = module.compute.vm_zone
}