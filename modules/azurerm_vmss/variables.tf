variable "vmss" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    admin_password      = string
  }))
}

variable "subnet_ids" {
  type = map(string)
}

variable "appgw_backend_pool_ids" {
  type = list(string)
}