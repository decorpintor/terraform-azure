resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "vnet" {
  source = "./modules/vnet"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  admin_ip            = var.admin_ip
}

module "web_vm" {
  source = "./modules/vm"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  vm_name            = "web-vm"
  subnet_id          = module.vnet.web_subnet_id
  private_ip_address = "10.0.1.10"
  admin_username     = var.admin_username
  ssh_public_key     = file(var.public_key_path)
  create_public_ip   = true
}

module "app_vm" {
  source = "./modules/vm"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  vm_name            = "app-vm"
  subnet_id          = module.vnet.app_subnet_id
  private_ip_address = "10.0.2.10"
  admin_username     = var.admin_username
  ssh_public_key     = file(var.public_key_path)
  create_public_ip   = false
}
