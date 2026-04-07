variable "bastions" {
    description = "Map of Bastion"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        subnet_key          = string   # ✅ ADD THIS
        ip_config = map(object({
            name = string
            pip_key = string            # ❗ change here
        }))

    }))
}

variable "subnet_ids" {
    type =map(any)
}


variable "pip_ids" {
  type = map(string)
}