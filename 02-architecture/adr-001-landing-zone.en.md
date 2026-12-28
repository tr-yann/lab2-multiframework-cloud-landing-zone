[Lire en Français](adr-001-landing-zone_fr.md) | English Version

# ADR-001: Landing Zone Architecture

## Status
Accepted

## Context
A governed cloud foundation is required before workload migration. The design must support the entity's DORA obligations, GDPR duties and ISO 27001 control objectives, while any residual NIS2 applicability is assessed separately. The design must be reproducible, auditable and cost-controlled.

## Decision

### 1. Account Structure
- **Management Account:** Billing, AWS Organizations and service control policies (SCPs).
- **Log Archive Account:** Centralised storage for CloudTrail and AWS Config logs, protected against unauthorised alteration and deletion.
- **Security Account:** GuardDuty, Security Hub and aggregated findings.
- **Workload Accounts:** Production, staging and development, separated by environment.

**Rationale:** Centralised, protected logging supports DORA's ICT risk-management and detection capabilities and reduces the ability of a compromised workload to alter its own evidence. DORA does not prescribe a universal seven-year retention period; retention must be set using applicable legal, regulatory, contractual and operational requirements.

### 2. Identity Baseline
- Enforce MFA on the root user and privileged access paths.
- Use IAM Identity Center (SSO) with centrally governed authentication.
- Avoid long-lived access keys for human users.
- Apply least privilege and restrict administrative actions through SCPs and IAM policies.

**Rationale:** ISO 27001 A.8.2 and A.8.5, and DORA's protection and prevention requirements under Article 9.

### 3. Guardrails (SCPs + AWS Config)
- Deny public S3 buckets unless a documented, approved exception exists.
- Deny unencrypted storage where encryption is supported and required by the baseline.
- Protect CloudTrail and AWS Config against unauthorised disablement or deletion.
- Require strong authentication for privileged actions.

**Rationale:** ISO 27001 A.8.2, A.8.5, A.8.12, A.8.15, A.8.16 and A.8.24; DORA Articles 9 and 10.

### 4. Logging
- CloudTrail organisation trail across enabled regions -> Log Archive account.
- VPC Flow Logs -> CloudWatch Logs and/or S3, according to operational needs.
- Apply documented retention tiers based on data classification, legal and contractual obligations, incident-investigation needs and cost. Protect log integrity and restrict access.

**Rationale:** DORA Article 10 detection capabilities and the entity's broader ICT risk-management framework; ISO 27001 A.8.15 and A.8.16. Do not treat NIS2 Article 21(2)(b) as a direct logging requirement: that provision concerns incident handling.

## Consequences
- **Positive:** Reproducible, auditable, mapped to control objectives and scalable for future workloads.
- **Negative:** Initial setup complexity and SCP debugging effort.
- **Mitigation:** Terraform modules, tested policies and a documented exception process.

## Alternatives Rejected
- **Single Account:** Weaker separation of duties and blast-radius containment.
- **Manual Console Setup:** Not reproducible and difficult to audit.
- **AWS Control Tower:** A viable managed alternative; custom Terraform is selected here to make the architecture and implementation decisions explicit in this portfolio lab.
