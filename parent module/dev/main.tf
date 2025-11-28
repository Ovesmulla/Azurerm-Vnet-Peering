module "resource_group" {
  source         = "../../child module/azurerm_resource_group"
  resource_group = var.resource_group
}

module "vnet" {
  depends_on = [module.resource_group]
  source     = "../../child module/azurerm_vnet"
  vnet       = var.vnet
}

module "vnet_peering" {
  depends_on  = [module.vnet, module.resource_group]
  source      = "../../child module/azurerm_vnet_peering"
  vnetperring = var.vnetperring

}
