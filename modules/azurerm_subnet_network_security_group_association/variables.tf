variable "subnet_ids" {
  type = map(string)
}

variable "nsg_ids" {
  type = map(string)
}

variable "nsgs" {
      type = map(any)
}