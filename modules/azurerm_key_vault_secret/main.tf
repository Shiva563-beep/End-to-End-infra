resource "azurerm_key_vault_secret" "secret" {
    for_each = var.secrets
    name = each.value.name
    value = each.value.value
    key_vault_id = var.key_vault_ids[each.value.key_vault_key]
     
}


output "secret_ids" {
  value = {
    for k, v in azurerm_key_vault_secret.secret : k => v.id
  }
}