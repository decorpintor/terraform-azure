variable "resource_group_name" {
  description = "Azure Resource Group Name"
  type        = string
  default     = "rg-network-lab"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "admin_username" {
  description = "Admin username for Linux VMs"
  type        = string
  default     = "azureuser"
}

variable "public_key_path" {
  description = "~/.ssh/id_rsa.pub"
  type        = string
}

variable "admin_ip" {
  description = "50.230.49.2/32"
  type        = string
}