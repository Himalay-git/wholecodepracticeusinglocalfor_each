# main.tf
# Key Vault naam globally unique hona chahiye, isliye har vault ke liye random suffix
resource "random_string" "suffix" {
  for_each = var.key_vaults

  length  = 4
  special = false
  upper   = false
}

resource "azurerm_key_vault" "this" {
  for_each = var.key_vaults

  name                       = "${var.name_prefix}-${each.key}-kv-${random_string.suffix[each.key].result}"
  resource_group_name        = var.resource_groups[each.value.rg_key].name
  location                   = var.resource_groups[each.value.rg_key].location
  tenant_id                  = var.tenant_id
  sku_name                   = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
  rbac_authorization_enabled = true 
  tags                       = var.tags
}
  resource "azurerm_role_assignment" "deployer" {
  for_each = var.key_vaults

  scope                = azurerm_key_vault.this[each.key].id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.object_id
}

resource "azurerm_key_vault_secret" "this" {
  for_each = var.secrets   # secrets non-sensitive hai, isliye for_each chalega

  name         = each.key
  value        = var.secret_values[each.key]
  key_vault_id = azurerm_key_vault.this[each.value.vault_key].id
}