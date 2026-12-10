# main.tf
locals {
  # Do-level flatten: har NSG ke har port ke liye ek rule
  # { "web-22" = {nsg_key="web", port=22, priority=100}, "web-80" = {...}, ... }
  rules = merge([
    for nsg_key, nsg in var.nsgs : {
      for idx, port in nsg.allow_ports :
      "${nsg_key}-${port}" => {
        nsg_key  = nsg_key
        rg_key   = nsg.rg_key
        port     = port
        priority = 100 + idx * 10
      }
    }
  ]...)
}

resource "azurerm_network_security_group" "this" {
  for_each = var.nsgs

  name                = "${var.name_prefix}-${each.key}-nsg"
  resource_group_name = var.resource_groups[each.value.rg_key].name
  location            = var.resource_groups[each.value.rg_key].location
  tags                = var.tags
}

resource "azurerm_network_security_rule" "allow" {
  for_each = local.rules

  name                        = "allow-${each.value.port}"
  priority                    = each.value.priority
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = tostring(each.value.port)
  source_address_prefix       = var.source_cidr
  destination_address_prefix  = "*"
  resource_group_name         = var.resource_groups[each.value.rg_key].name
  network_security_group_name = azurerm_network_security_group.this[each.value.nsg_key].name
}

resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = var.nsgs

  subnet_id                 = var.subnet_ids[each.value.subnet_key]
  network_security_group_id = azurerm_network_security_group.this[each.key].id
}