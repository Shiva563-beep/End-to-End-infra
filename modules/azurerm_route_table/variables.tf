variable "route_tables" {
    description = "Map of Route_Tables"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
    }))
}