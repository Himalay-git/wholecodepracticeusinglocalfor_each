resource "azurerm_virtual_network" "this" {
  for_each = var.vnets

  name                = "${var.name_prefix}-${each.key}-vnet"
  resource_group_name = var.resource_groups[each.value.rg_key].name
  location            = var.resource_groups[each.value.rg_key].location
  address_space       = each.value.address_space
  tags                = var.tags
}