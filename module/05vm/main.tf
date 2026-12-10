# main.tf
resource "azurerm_network_interface" "this" {
  for_each = var.vms

  name                = "${var.name_prefix}-${each.key}-nic"
  resource_group_name = var.resource_groups[each.value.rg_key].name
  location            = var.resource_groups[each.value.rg_key].location
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = (
      each.value.public_ip_key == null ? null : var.public_ip_ids[each.value.public_ip_key]
    )
  }
}

resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.vms

  name                            = "${var.name_prefix}-${each.key}"
  resource_group_name             = var.resource_groups[each.value.rg_key].name
  location                        = var.resource_groups[each.value.rg_key].location
  size                            = each.value.size
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.this[each.key].id]
  tags                            = var.tags

  os_disk {
    name                 = "${var.name_prefix}-${each.key}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}