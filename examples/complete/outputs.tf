output "log_groups" {
  description = "Log groups created by the module."
  value       = module.log_groups.log_groups
}

output "names" {
  description = "Map of logical key to log group name."
  value       = module.log_groups.names
}

output "arns" {
  description = "Map of logical key to log group ARN."
  value       = module.log_groups.arns
}
