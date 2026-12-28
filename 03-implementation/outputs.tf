output "log_bucket_arn" {
  description = "ARN of the central log archive bucket"
  value       = aws_s3_bucket.log_archive.arn
}

output "cloudtrail_arn" {
  description = "ARN of the CloudTrail instance"
  value       = aws_cloudtrail.main.arn
}

output "guardduty_detector_id" {
  description = "ID of the GuardDuty detector"
  value       = aws_guardduty_detector.main.id
}
output "log_archive_kms_key_arn" {
  description = "ARN of the dedicated KMS key used for central audit-log encryption"
  value       = aws_kms_key.log_archive.arn
}
