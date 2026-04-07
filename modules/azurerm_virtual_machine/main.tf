resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.vms
    name = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    size = each.value.size
    network_interface_ids = [var.nic_ids[each.value.nic_key]]
    admin_username = each.value.admin_username
    admin_password = data.azurerm_key_vault_secret.vm_secret[each.key].value
    disable_password_authentication = each.value.disable_password_authentication
   
   # admin_ssh_key {
   # username = "adminuser"
   # public_key = file("~/.ssh/id_rsa.pub")

   # }

    dynamic "os_disk" {
        for_each = each.value.os_disks
        content {
             name  = os_disk.value.name            
             caching = os_disk.value.caching
            storage_account_type = os_disk.value.storage_account_type
        }
    }
    
    


    dynamic "source_image_reference" {
        for_each = each.value.source_image_reference
        content {
        publisher = source_image_reference.value.publisher
        offer = source_image_reference.value.offer
        sku = source_image_reference.value.sku
        version = source_image_reference.value.version
        }
    } 
}


output "vm_ids" {
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm : k => vm.id
  }
}