variable "vms" {
  type = map(any)
}

variable "resource_group_name" {
  type = string
}

variable "vault_name" {
  type = string
}

variable "vm_ids" {
  type = map(string)
}

variable "policy_id" {
  type = string
}