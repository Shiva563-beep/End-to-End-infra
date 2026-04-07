variable "pips" {
    description = "Map of public Ip"
    type = map(object({
        name = string
        resource_group_name = string
        location = string
        allocation_method = string
    }))
}