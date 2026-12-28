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

  mock_resource "aws_kms_key" {
    defaults = {
      arn     = "arn:aws:kms:eu-west-3:123456789012:key/11111111-2222-3333-4444-555555555555"
      key_id  = "11111111-2222-3333-4444-555555555555"
      key_arn = "arn:aws:kms:eu-west-3:123456789012:key/11111111-2222-3333-4444-555555555555"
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
    condition     = anytrue([for rule in aws_s3_bucket_server_side_encryption_configuration.log_encryption.rule : anytrue([for encryption in rule.apply_server_side_encryption_by_default : encryption.sse_algorithm == "aws:kms"])])
    error_message = "The log archive must enforce KMS-backed server-side encryption."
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

run "kms_log_archive_assurance" {
  command = apply

  assert {
    condition = anytrue([
      for rule in aws_s3_bucket_server_side_encryption_configuration.log_encryption.rule :
      anytrue([
        for encryption in rule.apply_server_side_encryption_by_default :
        encryption.sse_algorithm == "aws:kms" &&
        encryption.kms_master_key_id == aws_kms_key.log_archive.arn
      ])
    ])
    error_message = "The S3 archive must use the dedicated KMS key."
  }

  assert {
    condition     = aws_cloudtrail.main.kms_key_id == aws_kms_key.log_archive.arn
    error_message = "CloudTrail must use the dedicated log archive KMS key."
  }

  assert {
    condition     = aws_kms_key.log_archive.enable_key_rotation
    error_message = "The central log archive KMS key must have automatic rotation enabled."
  }

  assert {
    condition     = aws_kms_key.log_archive.deletion_window_in_days >= 30
    error_message = "The KMS key deletion window must allow a controlled recovery period."
  }

  assert {
    condition     = aws_kms_alias.log_archive.target_key_id == aws_kms_key.log_archive.key_id
    error_message = "The log archive KMS alias must resolve to the dedicated key."
  }

  assert {
    condition = anytrue([
      for statement in jsondecode(aws_s3_bucket_policy.allow_cloudtrail.policy).Statement :
      statement.Sid == "DenyInsecureTransport" &&
      statement.Effect == "Deny" &&
      try(statement.Condition.Bool["aws:SecureTransport"] == "false", false)
    ])
    error_message = "The log archive bucket policy must deny insecure transport."
  }
}
