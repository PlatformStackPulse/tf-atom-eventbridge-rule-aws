variable "description" {
  description = "Description of the rule"
  type        = string
  default     = null
}

variable "event_bus_name" {
  description = "Name of the event bus (default for AWS events)"
  type        = string
  default     = "default"
}

variable "event_pattern" {
  description = "JSON event pattern to match"
  type        = string
  default     = null
}

variable "schedule_expression" {
  description = "Schedule expression (rate or cron)"
  type        = string
  default     = null
}

variable "rule_state" {
  description = "State of the rule (ENABLED, DISABLED)"
  type        = string
  default     = "ENABLED"
  validation {
    condition     = contains(["ENABLED", "DISABLED"], var.rule_state)
    error_message = "rule_state must be ENABLED or DISABLED."
  }
}
