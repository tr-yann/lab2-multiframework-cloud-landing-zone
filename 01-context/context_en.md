[🇫🇷 Lire en Français](context_fr.md) | 🇬🇧 English Version

# Context: Compliance-Embedded Cloud Landing Zone

## Business Problem
A NIS2 "essential entity" in the financial sector needs to migrate workloads to AWS. The Board has approved the migration, but the CISO has mandated that a secure "Landing Zone" (baseline multi-account structure, logging, and guardrails) must be built before any production workloads are deployed.

## Regulatory Constraints
- **NIS2 Article 21**: Requires baseline technical and organizational measures (MFA, encryption, logging).
- **DORA Article 9**: Requires protection and prevention (ICT risk management framework).
- **GDPR Article 32**: Requires security of processing (encryption, confidentiality, resilience).
- **ISO 27001:2022 Annex A**: Specifically A.8.2 (Privileged access), A.8.5 (Authentication), A.8.9 (Configuration), A.8.12 (Data leakage), A.8.15 (Logging), A.8.24 (Cryptography).

## Success Criteria
1. **Infrastructure as Code:** Terraform deploys the baseline environment consistently.
2. **Guardrails as Code:** Prevent misconfigurations (public buckets, unencrypted volumes) automatically using AWS Config and IAM policies.
3. **Centralized Logging:** CloudTrail and VPC Flow Logs stored securely with restricted access.
4. **Cost Visibility:** Detailed estimate of the monthly baseline cost.
5. **Governance:** A DPIA (GDPR) and an ICT Third-Party Register (DORA) ready for the cloud provider.

## Scope
- In scope: AWS Organizations baseline, S3 log archive, CloudTrail, GuardDuty, IAM password policy.
- Out of scope: Actual application workloads, on-premise networking (VPN/DirectConnect), physical datacenter security.

