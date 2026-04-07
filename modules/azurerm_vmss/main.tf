resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  for_each = var.vmss

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "Standard_B1s"
  instances           = 2
  admin_username      = "azureuser"

  admin_password = each.value.admin_password

  disable_password_authentication = false

  network_interface {
    name    = "vmss-nic"
    primary = true

    ip_configuration {
      name      = "internal"
      subnet_id = var.subnet_ids[each.value.subnet_key]

      application_gateway_backend_address_pool_ids = var.appgw_backend_pool_ids
    }
  }

  os_disk {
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