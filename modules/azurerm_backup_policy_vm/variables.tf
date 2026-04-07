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

variable "vault_names" {
  type = map(string)
}