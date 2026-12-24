module "log_groups" {
  source = "../../"

  retention_in_days = 30
  kms_key_id        = var.kms_key_arn
  log_group_class   = "STANDARD"

  log_groups = {
    app = {
      name              = "/ecs/example-app"
      retention_in_days = 90
    }
    access = {
      name            = "/ecs/example-app/access"
      log_group_class = "INFREQUENT_ACCESS"
      tags            = { Role = "access-logs" }
    }
    audit = {
      name                        = "/ecs/example-app/audit"
      retention_in_days           = 365
      deletion_protection_enabled = true
      skip_destroy                = true
    }
  }

  tags = {
    Environment = "prod"
    Owner       = "platform"
  }
}
