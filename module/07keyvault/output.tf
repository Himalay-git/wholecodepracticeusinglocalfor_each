# outputs.tf
output "uris" {
  value = { for k, v in azurerm_key_vault.this : k => v.vault_uri }
}