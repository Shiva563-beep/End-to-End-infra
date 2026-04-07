variable "key_vault" {
    description = "Map of key vault"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        enabled_for_disk_encryption = optional(bool)
        tenant_id = string
        soft_delete_retention_days = number
        purge_protection_enabled = optional(bool)
        sku_name = string
       
    }))
}