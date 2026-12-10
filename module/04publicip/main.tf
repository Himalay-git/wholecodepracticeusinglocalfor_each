resource "azurerm_public_ip" "this" {
  for_each = var.public_ips

  name                = "${var.name_prefix}-${each.key}-pip"
  resource_group_name = var.resource_groups[each.value.rg_key].name
  location            = var.resource_groups[each.value.rg_key].location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}