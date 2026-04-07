resource "azurerm_route_table" "rt" {
    for_each = var.route_tables
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
}

output "route_table_ids" {
  value = {
    for k, rt in azurerm_route_table.rt : k => rt.id
  }
}

output "route_table_names" {
  value = {
    for k, rt in azurerm_route_table.rt : k => rt.name
  }
}