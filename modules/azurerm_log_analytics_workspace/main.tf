resource "azurerm_log_analytics_workspace" "law" {
    for_each = var.log_analytics_workspaces
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    sku = each.value.sku
    retention_in_days = each.value.retention_in_days
}


output "workspace_id" {
  value = {
    for k, v in azurerm_log_analytics_workspace.law : k => v.id
  }
}