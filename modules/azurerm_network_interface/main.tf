resource "azurerm_network_interface" "nic" {
  for_each = var.nics
  name = each.value.name
  location = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name = "internal"
    subnet_id = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = var.pip_ids[each.value.pip_key]
  }
}



output "nic_ids" {
  value = {
    for k, nic in azurerm_network_interface.nic :
    k =>nic.id
  }
}

output "nic_private_ips" {
  value = {
    for k, nic in azurerm_network_interface.nic :
    k => nic.ip_configuration[0].private_ip_address
  }
}