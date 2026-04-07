variable "diagnostic_settings" {
  type = map(object({
    name         = string
    resource_key = string
    logs         = list(string)
    metrics      = list(string)
  }))
}

variable "resource_ids" {
  type = map(string)
}

variable "log_analytics_workspace_id" {
  type = string
}