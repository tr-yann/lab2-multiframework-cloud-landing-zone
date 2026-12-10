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
# 1. Centralized Logging (S3)
# DORA Art.10 (record keeping) & ISO 27001 A.8.15
# -----------------------------------------------------------------------------
resource "aws_s3_bucket" "log_archive" {
  bucket        = "lab2-central-logs-archive"
  force_destroy = true # For lab purposes only. In prod, set to false!
}

# Enforce Encryption (ISO 27001 A.8.24, GDPR Art.32)
resource "aws_s3_bucket_server_side_encryption_configuration" "log_encryption" {
  bucket = aws_s3_bucket.log_archive.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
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

  depends_on = [aws_s3_bucket_policy.allow_cloudtrail]
}

# Bucket policy to allow CloudTrail to write to S3
resource "aws_s3_bucket_policy" "allow_cloudtrail" {
  bucket = aws_s3_bucket.log_archive.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AWSCloudTrailAclCheck"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = "s3:GetBucketAcl"
        Resource  = aws_s3_bucket.log_archive.arn
      },
      {
        Sid       = "AWSCloudTrailWrite"
        Effect    = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action    = "s3:PutObject"
        Resource  = "${aws_s3_bucket.log_archive.arn}/*"
        Condition = {
          StringEquals = { "s3:x-amz-acl" = "bucket-owner-full-control" }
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
  minimum_password_length        = 14
  require_uppercase_characters   = true
  require_lowercase_characters   = true
  require_numbers                = true
  require_symbols                = true
  max_password_age               = 90
  password_reuse_prevention      = 24
  allow_users_to_change_password = true
}