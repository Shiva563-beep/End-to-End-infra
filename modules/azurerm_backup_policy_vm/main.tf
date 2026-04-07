resource "azurerm_backup_policy_vm" "policy" {
  for_each = var.backup_policies

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  recovery_vault_name = each.value.recovery_vault_name 

  timezone = "India Standard Time"

  backup {
    frequency = "Daily"
    time      = each.value.backup_time
  }

  retention_daily {
    count = each.value.retention_daily
  }
}


output "policy_ids" {
  value = {
    for k, policy in azurerm_backup_policy_vm.policy : k => policy.id
  }
}