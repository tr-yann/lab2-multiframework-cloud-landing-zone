[🇫🇷 Lire en Français](adr-001-landing-zone_fr.md) | 🇬🇧 English Version

# ADR-001: Landing Zone Architecture

## Status
Accepted

## Context
Need a cloud foundation satisfying NIS2, DORA, GDPR, and ISO 27001 before workload migration. The design must be reproducible, auditable, and cost-controlled.

## Decision

### 1. Account Structure
- **Management Account:** Billing, AWS Organizations, SCPs.
- **Log Archive Account:** Immutable storage for CloudTrail and Config logs (DORA Art.10 record-keeping).
- **Security Account:** GuardDuty, Security Hub, aggregated findings.
- **Workload Accounts:** Production, Staging, Dev (separated by environment).

**Rationale:** DORA Art.10 requires records preservation; NIS2 Art.21(2)(b) requires incident detection. Centralized logging in a dedicated account prevents a compromised workload from deleting its own logs.

### 2. Identity Baseline
- Root account MFA enforced.
- IAM Identity Center (SSO) with MFA enforced.
- No long-lived access keys for human users.
- Least-privilege policies via SCPs.

**Rationale:** ISO 27001 A.8.5 (secure authentication), NIS2 Art.21(2)(a).

### 3. Guardrails (SCPs + AWS Config)
- Deny public S3 buckets.
- Deny unencrypted storage (S3, EBS, RDS).
- Deny CloudTrail disable.
- Require MFA for IAM actions.

**Rationale:** ISO 27001 A.8.12 (data leakage), A.8.24 (cryptography), A.8.15/8.16 (logging), A.8.2 (privileged access).

### 4. Logging
- CloudTrail (all regions, org trail) -> Log archive account.
- VPC Flow Logs -> CloudWatch Logs -> S3.
- Retention: 1 year hot, 7 years cold (DORA record-keeping).

**Rationale:** NIS2 Art.21(2)(b), DORA Art.10, ISO 27001 A.8.15/8.16.

## Consequences
- **Positive:** Reproducible, auditable, framework-mapped, scalable for future workloads.
- **Negative:** Initial setup complexity, SCP debugging difficulty.
- **Mitigation:** Terraform modules, documented exception process.

## Alternatives Rejected
- **Single Account:** No blast radius containment, fails NIS2/DORA segregation requirements.
- **Manual Console Setup:** Not reproducible, not auditable.
- **AWS Control Tower:** Viable, but less transparent for a portfolio lab; chose custom Terraform to demonstrate hands-on IaC skills.

