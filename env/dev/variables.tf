variable "rgs" {

    description = "Map of resource Group"
    type = map(object({
    name = string
    location = string
    managed_by = optional(string)
    tags = optional(map(string))
    }))
}


variable "stgs" {
    description = "Map of storage account "
    type = map(object({
    name = string
    resource_group_name = string
    location = string
    account_tier = string
    account_replication_type = string
    tags = optional(map(string))
        
    }))
}




variable "vnets"  {
  description = "Map of Vnets, Subnets and Service EndPoints"
  type = map(object({

  name                = string
  location            = string
  resource_group_name = string
  address_space       = list(string)
  dns_servers         = list(string)
  tags = optional(map(string))


  }))

}

variable "subnets" {
    description = "Map Of subnets"
    type = map(object({
          name                 = string
          resource_group_name  = string
          virtual_network_name = string
          address_prefixes     = list(string)
    }))
}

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

variable "pips" {
    description = "Map of public Ip"
    type = map(object({
        name = string
        resource_group_name = string
        location = string
        allocation_method = string
        
    }))
}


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

variable "access_policies" {
  description = "Map of access policies"
  type = map(object({
    key_vault_key = string   # kv1, kv2 (match with KV keys)
    #tenant_id     = string
    #object_id     = string

    secret_permissions = list(string)
  }))
}

variable "secrets" {
  type = map(object({
    name          = string
    value         = string
    key_vault_key = string
  }))
}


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
  # 🔥 NIC mapping (NEW)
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


variable "bastions" {
  description = "Map of Bastion"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    ip_config = map(object({
      name    = string
      pip_key = string
    }))
  }))
}


variable "log_analytics_workspaces" {
    description = "Map of law"
    type = map(object({
                     name = string
                    location = string
                    resource_group_name = string
                   sku = string
                   retention_in_days = number


    }))

}


variable "diagnostic_settings" {
  description = "Map of diagnostic_settings"
  type = map(object({
    name         = string
    resource_key = string
    logs         = list(string)
    metrics      = list(string)
  }))
}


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


variable "backup_policies" {
  description = "Backup policy config"
  type = map(object({
    name                = string
    resource_group_name = string
    recovery_vault_name = string
    backup_time         = string
    retention_daily     = number
  }))
}

variable "firewalls" {
    description = "Map of Firewall"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        sku_name = string
        sku_tier = string
        ip_configurations = map(object({
            name = string
            subnet_key = string
            pip_key = string
        }))
    }))

}

variable "route_tables" {
    description = "Map of Route_Tables"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
    }))
}

variable "routes" {
  type = map(object({
    name                = string
    resource_group_name = string
    route_table_key     = string
    address_prefix      = string
    next_hop_type       = string
    firewall_key        = string
  }))
}

variable "route_table_association" {
  type = map(object({
    subnet_key      = string
    route_table_key = string
  }))
}

variable "app_gateways" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    pip_key             = string
  }))
}

variable "vmss" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    admin_password      = string
  }))
}

variable "vm_extensions" {
  type = map(object({
    name    = string
    vm_key  = string
    command = string
  }))
}

