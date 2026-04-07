variable "nics" {
    description = "Map of nics"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        subnet_key = string
        pip_key    = string
    }))
}

variable "subnet_ids" {
    type = map(string)
}

variable "pip_ids" {
  description = "Map of Public IP IDs for NICs"
  type        = map(string)
}