resource "azurerm_backup_protected_vm" "backup" {
  for_each = var.vms

  resource_group_name = var.resource_group_name
  recovery_vault_name = var.vault_name
  source_vm_id        = var.vm_ids[each.key]
  backup_policy_id    = var.policy_id
}