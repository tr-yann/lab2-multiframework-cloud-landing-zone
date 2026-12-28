terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-3" # Paris — Data residency for GDPR/NIS2
}


# -----------------------------------------------------------------------------
# 0. Dedicated log-archive KMS key
# CloudTrail uses this key for log-file encryption; rotation is enabled.
# -----------------------------------------------------------------------------
data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

resource "aws_kms_key" "log_archive" {
  description             = "Lab 2 central audit log archive encryption key"
  enable_key_rotation     = true
  deletion_window_in_days = 30
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "EnableAccountAdministration"
        Effect    = "Allow"
        Principal = { AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root" }
        Action    = "kms:*"
        Resource  = "*"
      },
      {
        Sid       = "AllowCloudTrailToEncryptTrailLogs"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = ["kms:GenerateDataKey*", "kms:DescribeKey"]
        Resource  = "*"
        Condition = {
          StringEquals = { "aws:SourceAccount" = data.aws_caller_identity.current.account_id }
          ArnEquals = {
            "aws:SourceArn" = "arn:aws:cloudtrail:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:trail/lab2-org-trail"
          }
        }
      }
    ]
  })
}

resource "aws_kms_alias" "log_archive" {
  name          = "alias/lab2-central-log-archive"
  target_key_id = aws_kms_key.log_archive.key_id
}

# -----------------------------------------------------------------------------
# 1. Centralized Logging (S3)
# DORA Art.10 (record keeping) & ISO 27001 A.8.15
# -----------------------------------------------------------------------------
resource "aws_s3_bucket" "log_archive" {
  # Account and region suffix prevents collisions in the globally unique S3 namespace.
  bucket        = "lab2-central-logs-${data.aws_caller_identity.current.account_id}-${replace(data.aws_region.current.name, "-", "")}"
  force_destroy = false
}

resource "aws_s3_bucket_versioning" "log_archive" {
  bucket = aws_s3_bucket.log_archive.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Enforce Encryption (ISO 27001 A.8.24, GDPR Art.32)
resource "aws_s3_bucket_server_side_encryption_configuration" "log_encryption" {
  bucket = aws_s3_bucket.log_archive.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.log_archive.arn
    }
  }
}

# Block Public Access (NIS2 Art.21(2)(h), ISO 27001 A.8.12)
resource "aws_s3_bucket_public_access_block" "log_privacy" {
  bucket                  = aws_s3_bucket.log_archive.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# -----------------------------------------------------------------------------
# 2. Audit Logging (CloudTrail)
# NIS2 Art.21(2)(b) (Incident detection)
# -----------------------------------------------------------------------------
resource "aws_cloudtrail" "main" {
  name                          = "lab2-org-trail"
  s3_bucket_name                = aws_s3_bucket.log_archive.id
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true
  kms_key_id                    = aws_kms_key.log_archive.arn

  depends_on = [aws_s3_bucket_policy.allow_cloudtrail]
}

# Bucket policy to allow CloudTrail to write to S3
resource "aws_s3_bucket_policy" "allow_cloudtrail" {
  bucket = aws_s3_bucket.log_archive.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "DenyInsecureTransport"
        Effect    = "Deny"
        Principal = "*"
        Action    = "s3:*"
        Resource  = [aws_s3_bucket.log_archive.arn, "${aws_s3_bucket.log_archive.arn}/*"]
        Condition = { Bool = { "aws:SecureTransport" = "false" } }
      },
      {
        Sid       = "AWSCloudTrailAclCheck"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = "s3:GetBucketAcl"
        Resource  = aws_s3_bucket.log_archive.arn
        Condition = {
          StringEquals = {
            "aws:SourceAccount" = data.aws_caller_identity.current.account_id
          }
          ArnLike = {
            "aws:SourceArn" = "arn:aws:cloudtrail:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:trail/lab2-org-trail"
          }
        }
      },
      {
        Sid       = "AWSCloudTrailWrite"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = "s3:PutObject"
        Resource  = "${aws_s3_bucket.log_archive.arn}/*"
        Condition = {
          StringEquals = {
            "s3:x-amz-acl"      = "bucket-owner-full-control"
            "aws:SourceAccount" = data.aws_caller_identity.current.account_id
          }
          ArnLike = {
            "aws:SourceArn" = "arn:aws:cloudtrail:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:trail/lab2-org-trail"
          }
        }
      }
    ]
  })
}

# -----------------------------------------------------------------------------
# 3. Threat Detection (GuardDuty)
# NIS2 Art.21(2)(b) (Incident detection)
# -----------------------------------------------------------------------------
resource "aws_guardduty_detector" "main" {
  enable = true

  datasources {
    s3_logs {
      enable = true
    }
    kubernetes {
      audit_logs {
        enable = true
      }
    }
    malware_protection {
      scan_ec2_instance_with_findings {
        ebs_volumes {
          enable = true
        }
      }
    }
  }
}

# -----------------------------------------------------------------------------
# 4. Identity Baseline (IAM Password Policy)
# ISO 27001 A.8.5 (Secure authentication)
# -----------------------------------------------------------------------------
resource "aws_iam_account_password_policy" "strict" {
  # Prefer long passphrases; do not force periodic rotation absent compromise.
  minimum_password_length        = 15
  require_uppercase_characters   = false
  require_lowercase_characters   = false
  require_numbers                = false
  require_symbols                = false
  password_reuse_prevention      = 24
  allow_users_to_change_password = true
}