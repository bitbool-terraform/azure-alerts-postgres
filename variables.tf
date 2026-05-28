variable "name" {
  description = "Base name/prefix for PostgreSQL alert resources."
  type        = string
}

variable "resource_group" {
  description = "Resource group where alert rules are created."
  type        = string
}

variable "location" {
  type        = string
}

variable "postgres_server_id" {
  type        = string
}

variable "action_group_ids" {
  description = "Action Group IDs created/passed by the root or generic alerts module."
  type        = list(string)
  default     = []
}

variable "alerts" {
  description = "PostgreSQL Flexible Server metric alert settings."
  type = object({
    cpu = optional(object({
      enabled     = optional(bool, true)
      threshold   = optional(number, 85)
      aggregation = optional(string, "Average")
      severity    = optional(number, 2)
      frequency   = optional(string, "PT1M")
      window_size = optional(string, "PT5M")
    }), {})

    memory = optional(object({
      enabled     = optional(bool, true)
      threshold   = optional(number, 80)
      aggregation = optional(string, "Average")
      severity    = optional(number, 2)
      frequency   = optional(string, "PT1M")
      window_size = optional(string, "PT5M")
    }), {})

    storage = optional(object({
      enabled     = optional(bool, true)
      threshold   = optional(number, 85)
      aggregation = optional(string, "Average")
      severity    = optional(number, 1)
      frequency   = optional(string, "PT5M")
      window_size = optional(string, "PT15M")
    }), {})
    active_connections = optional(object({
        enabled     = optional(bool, true)
        threshold   = optional(number, 200)
        aggregation = optional(string, "Maximum")
        severity    = optional(number, 2)
        frequency   = optional(string, "PT1M")
        window_size = optional(string, "PT5M")
    }), {})

    active_sessions = optional(object({
        enabled     = optional(bool, false)
        threshold   = optional(number, 50)
        aggregation = optional(string, "Maximum")
        severity    = optional(number, 2)
        frequency   = optional(string, "PT1M")
        window_size = optional(string, "PT5M")
    }), {})

    longest_query = optional(object({
        enabled           = optional(bool, false)
        threshold_seconds = optional(number, 60)
        aggregation       = optional(string, "Maximum")
        severity          = optional(number, 2)
        frequency         = optional(string, "PT1M")
        window_size       = optional(string, "PT5M")
    }), {})

  })

  default = {}
}

variable "tags" {
  description = "Tags to apply to alert resources."
  type        = map(string)
  default     = {}
}