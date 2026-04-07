variable "vms" {
    description = "Map of vms"
    type = map(object({
     name = string
     resource_group_name = string
     location = string
     size = string
     admin_username = string
     disable_password_authentication = optional(bool)

    #  KV mapping
    key_vault_key = string
    secret_name   = string

    #  NIC mapping (NEW)
    nic_key = string

     os_disks = map(object({
        name = string
        caching = string
        storage_account_type = string
     }))
    
    source_image_reference = optional(map(object({
        publisher = string
        offer = string
        sku = string
        version = string
    })))


    }))
}

variable "nic_ids" {
    type = map(string)
}

variable "key_vault_ids" {
  description = "KV IDs map"
  type        = map(string)
}