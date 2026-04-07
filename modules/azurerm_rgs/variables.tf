variable "rgs" {

    description = "Map of resource Group"
    type = map(object({
    name = string
    location = string
    managed_by = optional(string)
    tags = optional(map(string))
    }))
}