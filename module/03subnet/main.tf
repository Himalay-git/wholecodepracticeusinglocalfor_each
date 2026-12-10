resource "azurerm_subnet" "this" {
  for_each = var.subnets

  name                 = "${var.name_prefix}-${each.key}-snet"
  resource_group_name  = var.vnets[each.value.vnet_key].rg_name
  virtual_network_name = var.vnets[each.value.vnet_key].name
  address_prefixes     = [each.value.address_prefix]
}