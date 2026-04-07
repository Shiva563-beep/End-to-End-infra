output "vnet_details" {
  value = {
    for k, vnt in azurerm_virtual_network.vnets :
    k => {
      name                = vnt.name
      resource_group_name = vnt.resource_group_name
    }
  }
}