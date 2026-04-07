variable "access_policies" {
  description = "Map of access policies"
  type = map(object({
    key_vault_key = string   # kv1, kv2 (match with KV keys)
    #tenant_id     = string
    #object_id     = string

    secret_permissions = list(string)
  }))
}

variable "key_vault_ids" {
  description = "KV IDs from key vault module"
  type        = map(string)
}

