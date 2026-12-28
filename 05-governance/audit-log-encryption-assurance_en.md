# Central audit-log encryption and transport assurance

## Objective

The landing-zone baseline now uses a dedicated AWS KMS customer-managed key for the central S3 audit archive and CloudTrail log-file encryption. Automatic key rotation is enabled, key deletion has a 30-day recovery window, and an account-root statement preserves account-level key administration. The CloudTrail service grant is scoped to the expected source account and trail ARN.

The bucket policy also denies S3 requests made without TLS. The existing controls remain: versioning, all four S3 Block Public Access settings, CloudTrail multi-region logging and log-file integrity validation.

## Assurance controls

| Control | Implementation | Automated assertion |
|---|---|---|
| Dedicated encryption key | aws_kms_key.log_archive | Key resource present |
| Rotation | enable_key_rotation = true | Terraform test |
| Key recovery window | 30 days | Terraform test |
| Key administration | Account root principal | Policy review |
| CloudTrail encryption | kms_key_id | Terraform test |
| S3 default encryption | aws:kms and key ARN | Terraform test |
| CloudTrail service access | Source account and trail ARN conditions | Policy review |
| Transport confidentiality | Explicit deny when aws:SecureTransport is false | Terraform test |

## Design considerations and limits

- KMS key rotation does not rotate historical ciphertext; AWS KMS retains prior key material for decryption.
- Key deletion remains a destructive administrative action after the waiting period. A production deployment should add change approval, break-glass controls and retention/legal-hold policy.
- The policy is a single-account, single-region teaching baseline. Multi-account organisation trails require a separately designed account and organisation policy model.
- The bucket name and CloudTrail trail name are fixed to this lab. Reusable modules should parameterise names and validate account/region boundaries.
- Terraform mock-provider tests prove configuration assertions against the plan model; they do not prove AWS IAM evaluation, CloudTrail delivery, KMS grants or operational recovery.
- No AWS account deployment or live CloudTrail delivery test is claimed.

## Operational acceptance before production

1. Review the KMS key policy against the actual trail ARN and account.
2. Apply in a non-production account using an approved deployment role.
3. Confirm CloudTrail status and successful delivery to the intended S3 prefix.
4. Verify the object encryption metadata and KMS key ARN on delivered log objects.
5. Test denied non-TLS access and confirm legitimate CloudTrail delivery is unaffected.
6. Confirm key rotation, monitoring, alerting, backup/retention, deletion protection and break-glass procedures.
7. Record evidence, owner, date, environment and change approval.

This is a hardened reference configuration, not a compliance certification or production assurance statement.
