resource "aws_cloudwatch_event_rule" "this" {
  count = module.this.enabled ? 1 : 0

  name                = module.this.id
  description         = var.description
  event_bus_name      = var.event_bus_name
  event_pattern       = var.event_pattern
  schedule_expression = var.schedule_expression
  state               = var.rule_state

  tags = module.this.tags
}
