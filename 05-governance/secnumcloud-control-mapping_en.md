[🇫🇷 Lire en Français](secnumcloud-control-mapping_fr.md) | 🇬🇧 English Version

# SecNumCloud 3.2 Control Mapping (ANSSI)

## Scope
SecNumCloud is the ANSSI qualification for trusted cloud services. Version 3.2 contains 37 requirements covering security architecture, operational procedures, staff vetting, supply chain integrity and corporate governance. It is designed for EU sovereign providers and excludes non-EU hyperscalers in practice.

## Key Requirement Areas
- Data sovereignty and EU location of the provider headquarters.
- Encryption, key management and data reversibility.
- Administrator vetting, dedicated workstations and location constraints.
- Incident management, continuity and regular penetration testing.
- Supply chain integrity and subcontractor control.

## Mapping to Lab 2 Cloud Landing Zone

| SecNumCloud requirement area | Lab 2 control | Evidence |
|---|---|---|
| Data location and sovereignty | AWS region eu-west-3 (Paris), no cross-region replication without approval | Terraform provider region, data-flow diagram |
| Encryption and key management | S3 SSE, KMS/CMK, TLS enforcement | Terraform encryption configuration, key policy |
| IAM and privileged access | Least privilege, MFA, no long-lived keys | IAM policy, identity provider configuration |
| Logging and monitoring | CloudTrail, Config, GuardDuty, central log archive | Terraform logging resources, retention policy |
| Incident response | Runbooks, escalation, forensic readiness | Incident playbook, contact list, test record |
| Backup and reversibility | Versioning, lifecycle, export procedure | Backup policy, restore test, exit plan |
| Supply chain | Subcontractor inventory, security clauses | Vendor register, contract clauses |

## Qualification Readiness Checklist
- Confirm EU ownership and governance structure.
- Document data location, subprocessors and transfer mechanisms.
- Produce encryption, IAM, logging and incident-response evidence.
- Provide reversibility and exit plan.
- Validate with a qualified auditor and ANSSI requirements.
