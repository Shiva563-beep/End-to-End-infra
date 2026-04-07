variable "vnets"  {
  description = "Map of Vnets, Subnets and Service EndPoints"
  type = map(object({

  name                = string
  location            = string
  resource_group_name = string
  address_space       = list(string)
  dns_servers         = list(string)
  tags = optional(map(string))


  }))

}

