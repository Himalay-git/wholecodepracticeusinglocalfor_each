# outputs.tf
output "private_ips" {
  value = { for k, n in azurerm_network_interface.this : k => n.private_ip_address }
}