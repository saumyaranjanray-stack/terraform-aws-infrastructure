output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.vpc.private_subnet_id
}

output "windows_instance_id" {
  description = "Windows EC2 instance ID"
  value       = module.windows_vm.instance_id
}

output "windows_private_ip" {
  description = "Windows EC2 private IP"
  value       = module.windows_vm.private_ip
}