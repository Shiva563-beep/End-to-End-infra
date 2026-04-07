variable "app_gateways" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    pip_key             = string
  }))
}

variable "subnet_ids" {
  type = map(string)
}

variable "pip_ids" {
  type = map(string)
}

variable "backend_ips" {
  type = map(string)
}