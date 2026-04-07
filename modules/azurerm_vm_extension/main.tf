resource "azurerm_virtual_machine_extension" "custom" {
  for_each = var.vm_extensions

  name                 = each.key
  virtual_machine_id   = var.vm_ids[each.value.vm_key]
  publisher            = "Microsoft.Azure.Extensions"
  type                 = "CustomScript"
  type_handler_version = "2.1"

  settings = jsonencode({
    commandToExecute = each.value.command
  })
}


output "extension_ids" {
  value = {
    for k, v in azurerm_virtual_machine_extension.custom :
    k => v.id
  }
}