resource "azurerm_subnet_network_security_group_association" "nsga" {
   for_each = var.nsgs
   subnet_id                 = var.subnet_ids[each.value.subnet_key]
   network_security_group_id = var.nsg_ids[each.key]
}