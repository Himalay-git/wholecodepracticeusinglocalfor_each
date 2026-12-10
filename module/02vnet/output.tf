output "vnets" {
  value = {
    for k, v in azurerm_virtual_network.this :
    k => { id = v.id, name = v.name, rg_name = v.resource_group_name }
  }
}