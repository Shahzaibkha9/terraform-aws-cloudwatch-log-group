# Unit tests run against a mock provider, so they need no AWS credentials.

mock_provider "aws" {}

run "plans_with_defaults" {
  command = plan

  variables {
    log_groups = {
      app = { name = "/ecs/unit-test-app" }
    }
  }

  assert {
    condition     = aws_cloudwatch_log_group.this["app"].name == "/ecs/unit-test-app"
    error_message = "The log group name must come from the per-group map entry."
  }

  assert {
    condition     = aws_cloudwatch_log_group.this["app"].retention_in_days == 90
    error_message = "retention_in_days must default to 90 days."
  }

  assert {
    condition     = aws_cloudwatch_log_group.this["app"].log_group_class == "STANDARD"
    error_message = "log_group_class must default to STANDARD."
  }

  assert {
    condition     = aws_cloudwatch_log_group.this["app"].kms_key_id == null
    error_message = "kms_key_id must be null when no KMS key is configured."
  }
}

run "per_group_overrides_win" {
  command = plan

  variables {
    retention_in_days = 30
    log_group_class   = "STANDARD"

    log_groups = {
      app    = { name = "/ecs/app", retention_in_days = 180 }
      access = { name = "/ecs/access", log_group_class = "INFREQUENT_ACCESS" }
    }
  }

  assert {
    condition     = aws_cloudwatch_log_group.this["app"].retention_in_days == 180
    error_message = "Per-group retention_in_days must override the module default."
  }

  assert {
    condition     = aws_cloudwatch_log_group.this["access"].log_group_class == "INFREQUENT_ACCESS"
    error_message = "Per-group log_group_class must override the module default."
  }
}

run "kms_default_applies_to_all_groups" {
  command = plan

  variables {
    kms_key_id = "arn:aws:kms:us-east-1:111111111111:key/00000000-0000-0000-0000-000000000000"

    log_groups = {
      app     = { name = "/ecs/app" }
      metrics = { name = "/ecs/metrics" }
    }
  }

  assert {
    condition = alltrue([
      for k, v in aws_cloudwatch_log_group.this :
      v.kms_key_id == "arn:aws:kms:us-east-1:111111111111:key/00000000-0000-0000-0000-000000000000"
    ])
    error_message = "All log groups must inherit the module-wide kms_key_id."
  }
}

run "tags_merge_module_and_per_group" {
  command = plan

  variables {
    tags = { Environment = "prod", Owner = "platform" }

    log_groups = {
      app = {
        name = "/ecs/app"
        tags = { Role = "app-logs", Owner = "app-team" }
      }
    }
  }

  assert {
    condition = (
      aws_cloudwatch_log_group.this["app"].tags.Environment == "prod" &&
      aws_cloudwatch_log_group.this["app"].tags.Role == "app-logs" &&
      aws_cloudwatch_log_group.this["app"].tags.Owner == "app-team"
    )
    error_message = "Per-group tags must merge with and override module-wide tags."
  }
}

run "create_false_skips_all_log_groups" {
  command = plan

  variables {
    create = false

    log_groups = {
      app = { name = "/ecs/app" }
    }
  }

  assert {
    condition     = length(aws_cloudwatch_log_group.this) == 0
    error_message = "No log groups must be created when create = false."
  }
}

run "rejects_invalid_log_group_class" {
  command = plan

  variables {
    log_group_class = "ARCHIVE"
  }

  expect_failures = [var.log_group_class]
}
