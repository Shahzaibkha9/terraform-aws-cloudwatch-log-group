variable "kms_key_arn" {
  type        = string
  description = "KMS key ARN used to encrypt the log groups. Pass a real key ARN when applying against AWS."
  default     = "arn:aws:kms:us-east-1:123456789012:key/00000000-0000-0000-0000-000000000000"
}
