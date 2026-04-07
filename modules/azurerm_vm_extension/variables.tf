variable "vm_extensions" {
  type = map(object({
    vm_key = string
    command = string
  }))
}

variable "vm_ids" {
  type = map(string)
}

