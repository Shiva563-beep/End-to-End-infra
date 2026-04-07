
resource "azurerm_key_vault" "kv" {
    for_each = var.key_vault
    name                        = each.value.name
    location                    = each.value.location
    resource_group_name         = each.value.resource_group_name
    enabled_for_disk_encryption = each.value.enabled_for_disk_encryption
    tenant_id                   = each.value.tenant_id
    soft_delete_retention_days  = each.value.soft_delete_retention_days
    purge_protection_enabled    = each.value.purge_protection_enabled
    sku_name                    = each.value.sku_name
    
}



output "key_vault_ids" {
    value = {
        for k, v in azurerm_key_vault.kv :
        k => v.id
    }
}

output "key_vault_names" {
    value = {
        for k, v in azurerm_key_vault.kv :
        k =>v.name
    }

}
