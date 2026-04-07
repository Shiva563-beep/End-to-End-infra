variable "secrets" {
    description = "Map of secretes"
    type = map(object({
        name          = string
        value         = string
        key_vault_key = string   # 🔥 mapping key
    }))
}

variable "key_vault_ids" {
  description = "KV IDs"
  type        = map(string)
}