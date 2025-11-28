data "azurerm_virtual_network" "vnet" {
  for_each            = var.vnetperring
  name                = each.value.remote_vnetname
  resource_group_name = each.value.resource_group_name
}
