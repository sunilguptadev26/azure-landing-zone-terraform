module "rg" {
  source   = "../../modules/azurerm_resource_group"
  name     = "rg-alz-${var.environment}-01"
  location = var.location
  tags     = { Environment = var.environment, ManagedBy = "Terraform" }
}

module "vnet" {
  source              = "../../modules/azurerm_virtual_network"
  name                = "vnet-alz-${var.environment}-01"
  location            = var.location
  resource_group_name = module.rg.name
  address_space       = var.vnet_address_space
  tags                = { Environment = var.environment, ManagedBy = "Terraform" }
}
