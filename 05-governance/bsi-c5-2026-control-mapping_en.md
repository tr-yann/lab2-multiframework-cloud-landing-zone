[Lire en Français](bsi-c5-2026-control-mapping_fr.md) | English Version

# BSI C5:2026 Control Mapping

## Scope
The Cloud Computing Compliance Criteria Catalogue (C5) is the German BSI baseline for secure cloud services. C5:2026 is the latest substantive revision of the catalogue and supersedes C5:2020. Its criteria apply to assurance engagements with specified dates or periods beginning on or after 1 June 2027; earlier adoption is permitted. Until then, confirm which edition is applicable to the assurance period. The catalogue is intended for cloud providers, auditors and customers.

## Key Domains
- IAM and access management.
- Cryptography and key management.
- Logging, monitoring and incident response.
- Business continuity and service availability.
- Supply chain and subcontractor management.
- Multi-tenancy and tenant isolation.

## Mapping to Lab 2 Cloud Landing Zone

| C5 domain | Lab 2 control | Evidence |
|---|---|---|
| IAM | Least privilege, MFA, role-based access | IAM policy, SSO/MFA configuration |
| Cryptography | S3 SSE, KMS/CMK, TLS 1.2+ | Terraform encryption, TLS policy |
| Logging and monitoring | CloudTrail, Config, GuardDuty, central SIEM | Terraform logging resources, retention |
| Incident response | Runbooks, escalation, post-incident review | Playbook, incident register |
| Business continuity | Multi-AZ, backup, restore tests | Backup policy, restore test record |
| Supply chain | Subcontractor inventory, security clauses | Vendor register, contract evidence |
| Multi-tenancy | Account isolation, no shared credentials | Account structure diagram, IAM boundaries |

## Readiness Checklist
- Confirm C5:2026 scope and subcriteria selected.
- Map controls to ISO 27001 and SOC 2 evidence.
- Prepare tenant isolation and sovereignty documentation.
- Validate with a C5 auditor.

