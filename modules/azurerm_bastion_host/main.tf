resource "azurerm_bastion_host" "bastion_host" {
    for_each = var.bastions
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name

    dynamic "ip_configuration" {
        for_each = each.value.ip_config
        content {
            name = ip_configuration.value.name
            subnet_id = var.subnet_ids[each.value.subnet_key]
            public_ip_address_id = var.pip_ids[ip_configuration.value.pip_key]  # ✅ FIX

       
    }
}

}