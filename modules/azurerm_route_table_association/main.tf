resource "azurerm_subnet_route_table_association" "assoc" {
  for_each = var.route_table_association

  subnet_id      = var.subnet_ids[each.value.subnet_key]
  route_table_id = var.route_table_ids[each.value.route_table_key]
}