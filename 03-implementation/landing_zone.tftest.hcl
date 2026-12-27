mock_provider "aws" {
  mock_data "aws_caller_identity" {
    defaults = {
      account_id = "123456789012"
      arn        = "arn:aws:iam::123456789012:user/terraform-test"
      user_id    = "AIDATESTUSER"
    }
  }

  mock_data "aws_region" {
    defaults = {
      name = "eu-west-3"
    }
  }
}

run "security_baseline_plan" {
  command = plan

  assert {
    condition     = aws_s3_bucket.log_archive.bucket == "lab2-central-logs-123456789012-euwest3"
    error_message = "The log archive bucket must be uniquely scoped to the mocked account and region."
  }

  assert {
    condition     = aws_s3_bucket_versioning.log_archive.versioning_configuration[0].status == "Enabled"
    error_message = "Centralised audit-log versioning must be enabled."
  }

  assert {
    condition     = contains(flatten([for rule in aws_s3_bucket_server_side_encryption_configuration.log_encryption.rule : [for encryption in rule.apply_server_side_encryption_by_default : encryption.sse_algorithm]]), "AES256")
    error_message = "The log archive must enforce server-side encryption."
  }

  assert {
    condition = (
      aws_s3_bucket_public_access_block.log_privacy.block_public_acls &&
      aws_s3_bucket_public_access_block.log_privacy.block_public_policy &&
      aws_s3_bucket_public_access_block.log_privacy.ignore_public_acls &&
      aws_s3_bucket_public_access_block.log_privacy.restrict_public_buckets
    )
    error_message = "All S3 Block Public Access controls must be enabled."
  }

  assert {
    condition     = aws_cloudtrail.main.is_multi_region_trail && aws_cloudtrail.main.enable_log_file_validation
    error_message = "CloudTrail must be multi-region and validate log-file integrity."
  }

  assert {
    condition     = aws_guardduty_detector.main.enable
    error_message = "GuardDuty detection must be enabled."
  }

  assert {
    condition     = aws_iam_account_password_policy.strict.minimum_password_length == 15
    error_message = "The IAM password baseline must require at least 15 characters."
  }
}
