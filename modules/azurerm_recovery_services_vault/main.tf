resource "azurerm_recovery_services_vault" "vault" {
    for_each = var.recovery_vaults
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    sku = each.value.sku
     soft_delete_enabled = each.value.soft_delete_enabled
}

output "vault_ids" {
  value = {
    for k, v in azurerm_recovery_services_vault.vault : k => v.id
  }
}


output "vault_names" {
  value = {
    for k, v in azurerm_recovery_services_vault.vault : k => v.name
  }
}