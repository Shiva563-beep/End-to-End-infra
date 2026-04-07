variable "recovery_vaults" {
    description = "map of vaults"
    type = map(object({
            name = string
            location = string
            resource_group_name = string
            sku = string
            soft_delete_enabled = bool
    }))
}