output "web_vm_public_ip" {
  description = "Public IP address of web VM"
  value       = module.web_vm.public_ip_address
}

output "web_vm_private_ip" {
  description = "Private IP address of web VM"
  value       = module.web_vm.private_ip_address
}

output "app_vm_private_ip" {
  description = "Private IP address of app VM"
  value       = module.app_vm.private_ip_address
}