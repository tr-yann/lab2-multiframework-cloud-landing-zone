[Lire en Français](secnumcloud-control-mapping_fr.md) | English Version

# SecNumCloud 3.2 Control Mapping (ANSSI)

## Scope
SecNumCloud is an ANSSI qualification framework for cloud service offerings. Its requirements address security architecture, operational procedures, personnel safeguards, supply-chain integrity, governance and sovereignty-related protections. Qualification must be assessed against the applicable version of the framework and the specific service offering. Do not infer eligibility or ineligibility solely from a provider's nationality or headquarters. Assess the provider's legal structure, effective control, jurisdictional exposure, service scope and the evidence required by ANSSI.

## Key requirement areas
- Data location, sovereignty and applicable legal jurisdiction.
- Encryption, key management and data reversibility.
- Administrator access, personnel safeguards and operational-location constraints.
- Incident management, continuity and security testing.
- Supply-chain integrity and subcontractor control.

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

## Qualification readiness checklist
- Assess the provider's ownership, legal structure, effective control and jurisdictional exposure against the applicable ANSSI requirements.
- Document data location, subprocessors and transfer mechanisms.
- Produce encryption, IAM, logging and incident-response evidence.
- Provide reversibility and exit plan.
- Validate the mapping with a qualified auditor and the applicable ANSSI requirements.

*This mapping is a readiness aid, not a SecNumCloud conformity assessment or evidence of qualification. The presence of a control in the landing-zone design does not establish that the cloud service itself is qualified.*
