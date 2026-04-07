data "azurerm_key_vault_secret" "vm_secret" {
  for_each = var.vms

  name         = each.value.secret_name   #  dynamic secret name
  key_vault_id = var.key_vault_ids[each.value.key_vault_key]  #  correct KV ID
}

output "secret_value" {
  value = {
    for k, v in data.azurerm_key_vault_secret.vm_secret : k => v.value
  }
  sensitive = true
}