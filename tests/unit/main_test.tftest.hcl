# Unit Tests for tf-atom-eventbridge-rule-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:      terraform test -test-directory=tests/unit
# Run verbose:   terraform test -test-directory=tests/unit -verbose
#
# Assertions only touch plan-KNOWN values (the tf-label id, input
# pass-throughs, and the null-when-disabled outputs). Computed values
# like arn are unknown under a mock provider and are NOT asserted.

mock_provider "aws" {}

variables {
  # tf-label identity
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module inputs
  schedule_expression = "rate(5 minutes)"
  description         = "Unit test rule"
  rule_state          = "ENABLED"
}

# ---------------------------------------------------------------------------
# Test: rule is created when the module is enabled
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled"
  }

  assert {
    condition     = output.name == "eg-test-thing"
    error_message = "rule name should equal the tf-label id 'eg-test-thing'"
  }

  assert {
    condition     = length(aws_cloudwatch_event_rule.this) == 1
    error_message = "exactly one aws_cloudwatch_event_rule should be planned when enabled"
  }
}

# ---------------------------------------------------------------------------
# Test: inputs are passed through to the resource
# ---------------------------------------------------------------------------
run "passes_through_inputs" {
  command = plan

  assert {
    condition     = aws_cloudwatch_event_rule.this[0].schedule_expression == "rate(5 minutes)"
    error_message = "schedule_expression should be passed through to the event rule"
  }

  assert {
    condition     = aws_cloudwatch_event_rule.this[0].state == "ENABLED"
    error_message = "rule_state should be passed through as the event rule state"
  }
}

# ---------------------------------------------------------------------------
# Test: nothing is created when the module is disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_cloudwatch_event_rule.this) == 0
    error_message = "no event rule should be planned when the module is disabled"
  }

  assert {
    condition     = output.arn == null
    error_message = "arn output should be null when the module is disabled"
  }
}
