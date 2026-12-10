resource "azurerm_resource_group" "this" {
  for_each = var.resource_groups

  name     = "${var.name_prefix}-${each.key}-rg"
  location = each.value.location
  tags     = var.tags
}