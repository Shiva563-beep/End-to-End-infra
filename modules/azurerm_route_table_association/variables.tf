variable "route_table_association" {
  type = map(object({
    subnet_key      = string
    route_table_key = string
  }))
}

variable "subnet_ids" {
  type = map(string)
}

variable "route_table_ids" {
  type = map(string)
}
