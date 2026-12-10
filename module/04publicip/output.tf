output "ids" {
  value = { for k, p in azurerm_public_ip.this : k => p.id }
}