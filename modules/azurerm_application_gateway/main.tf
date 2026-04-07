resource "azurerm_application_gateway" "appgw" {
  for_each = var.app_gateways

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 2
  }

  gateway_ip_configuration {
    name      = "appgw-ip-config"
    subnet_id = var.subnet_ids[each.value.subnet_key]
  }

  frontend_port {
    name = "frontend-port"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = var.pip_ids[each.value.pip_key]
  }

  #  (1) BACKEND POOL
  backend_address_pool {
    name = "backend-pool"

  
  }

  #  (2) HEALTH PROBE (YAHAN ADD KARNA)
  probe {
    name                = "http-probe"
    protocol            = "Http"
    path                = "/"
    interval            = 30
    timeout             = 30
    unhealthy_threshold = 3
    host                = "127.0.0.1"
  }

  #  (3) BACKEND SETTINGS (PROBE LINK)
  backend_http_settings {
    name                  = "http-setting"
    port                  = 80
    protocol              = "Http"
    cookie_based_affinity = "Disabled"
    request_timeout       = 30

    probe_name = "http-probe"   #  LINK
  }

  #  (4) LISTENER
  http_listener {
    name                           = "listener"
    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "frontend-port"
    protocol                       = "Http"
  }

  #  (5) ROUTING RULE
  request_routing_rule {
    name                       = "rule1"
    rule_type                  = "Basic"
    http_listener_name         = "listener"
    backend_address_pool_name  = "backend-pool"
    backend_http_settings_name = "http-setting"
    priority                   = 100
  }
}

output "appgw_ids" {
  value = {
    for k, ag in azurerm_application_gateway.appgw : k => ag.id
  }
}


output "backend_pool_ids" {
  value = flatten([
    for ag in azurerm_application_gateway.appgw :
    [
      for pool in ag.backend_address_pool :
      pool.id
    ]
  ])
}