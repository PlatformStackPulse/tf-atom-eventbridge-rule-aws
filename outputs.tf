output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "arn" {
  description = "ARN of the event rule"
  value       = try(aws_cloudwatch_event_rule.this[0].arn, null)
}

output "name" {
  description = "Name of the event rule"
  value       = try(aws_cloudwatch_event_rule.this[0].name, null)
}
