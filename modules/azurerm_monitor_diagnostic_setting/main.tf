resource "azurerm_monitor_diagnostic_setting" "diagnostic" {
  for_each = var.diagnostic_settings

  name                       = each.value.name
  target_resource_id         = var.resource_ids[each.value.resource_key]
  log_analytics_workspace_id = var.log_analytics_workspace_id

  dynamic "enabled_log" {
    for_each = each.value.logs
    content {
      category = enabled_log.value
    }
  }

  dynamic "metric" {
    for_each = each.value.metrics
    content {
      category = metric.value
      enabled  = true
    }
  }
}