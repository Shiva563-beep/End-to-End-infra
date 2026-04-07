variable "nsgs" {
    description = "Map of NSGS"
    type = map(object({
    name = string
    location = string
    resource_group_name = string
    subnet_key          = string   # 👈 ADD THIS
    tags = map(string)

        rules = map(object({
        name = string
        priority = number
        direction = string
        access = string
        protocol = string
        source_port_range = optional(string)
        destination_port_range = optional(string)
        source_address_prefix = optional(string)
        destination_address_prefix = optional(string)
    }))

    }))


}