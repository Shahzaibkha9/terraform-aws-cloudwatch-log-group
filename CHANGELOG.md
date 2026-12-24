# Changelog

All notable changes to this module are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the module uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.0.0] - 2026-12-24

### Added

- Initial release of the CloudWatch log group module.
- Multi-group support via `log_groups` map with `for_each` on `aws_cloudwatch_log_group`.
- Per-group overrides for `name`, `retention_in_days`, `kms_key_id`, `log_group_class`, `skip_destroy`, `deletion_protection_enabled` and `tags`.
- Module-wide defaults for retention (90 days), KMS encryption and log group class.
- `log_group_class` validation accepting only `STANDARD` or `INFREQUENT_ACCESS`.
- Outputs: `log_groups` (name + ARN map), `names` and `arns` keyed by the logical group key.
- Examples, unit tests and CI from the SUDO module template.

[Unreleased]: https://github.com/sudo-terraform-aws-modules/terraform-aws-cloudwatch-log-group/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/sudo-terraform-aws-modules/terraform-aws-cloudwatch-log-group/releases/tag/v1.0.0
