resource "azurerm_firewall" "fw" {
    for_each = var.firewalls
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    sku_name = each.value.sku_name
    sku_tier = each.value.sku_tier

    dynamic "ip_configuration" {
        for_each = each.value.ip_configurations
        content {
                     name = ip_configuration.value.name
                     subnet_id = var.subnet_ids[ip_configuration.value.subnet_key]
                     public_ip_address_id = var.pip_ids[ip_configuration.value.pip_key]
    }

        }
   

}

output "firewall_private_ips" {
  value = {
    for k, fw in azurerm_firewall.fw : k => fw.ip_configuration[0].private_ip_address
  }
}