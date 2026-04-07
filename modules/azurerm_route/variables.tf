variable "routes" {
  description = "Route config"
  type = map(object({
    name                = string
    resource_group_name = string
    route_table_key     = string
    address_prefix      = string
    next_hop_type       = string
    firewall_key        = string
  }))
}

variable "route_table_names" {
  type = map(string)
}

variable "firewall_private_ips" {
  type = map(string)
}