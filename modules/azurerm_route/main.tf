resource "azurerm_route" "route" {
  for_each = var.routes

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  route_table_name    = var.route_table_names[each.value.route_table_key]

  address_prefix         = each.value.address_prefix
  next_hop_type          = each.value.next_hop_type
  next_hop_in_ip_address = var.firewall_private_ips[each.value.firewall_key]
}