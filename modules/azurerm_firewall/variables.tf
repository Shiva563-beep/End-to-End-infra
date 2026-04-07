variable "firewalls" {
    description = "Map of Firewall"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        sku_name = string
        sku_tier = string
        ip_configurations = map(object({
            name = string
            subnet_key = string
            pip_key = string
        }))
    }))

}


variable "subnet_ids" {
  type = map(string)
}

variable "pip_ids" {
  type = map(string)
}