resource "azurerm_key_vault_access_policy" "policy" {
    for_each = var.access_policies
    key_vault_id = var.key_vault_ids[each.value.key_vault_key]

  tenant_id = data.azurerm_client_config.current.tenant_id
  object_id = data.azurerm_client_config.current.object_id

  secret_permissions = each.value.secret_permissions
}

data "azurerm_client_config" "current" {}