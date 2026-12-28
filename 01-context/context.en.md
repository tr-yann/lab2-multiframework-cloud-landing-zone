[Lire en Français](context_fr.md) | English Version

# Context: Compliance-Embedded Cloud Landing Zone

## Business Problem
A fictional French financial entity within the scope of DORA is migrating workloads to AWS. It may also be identified as an essential or important entity under the French rules transposing NIS2. For overlapping ICT risk-management and incident-reporting requirements, DORA is the sector-specific legal act; residual NIS2 obligations and national coordination requirements must be assessed separately. The Board has approved the migration, but the CISO has mandated that a secure landing zone (multi-account structure, logging and guardrails) must be built before production workloads are deployed.

## Regulatory Constraints
- **DORA (Regulation (EU) 2022/2554):** ICT risk management, protection and prevention, detection, response and recovery, and ICT third-party risk.
- **NIS2 (Directive (EU) 2022/2555):** DORA takes precedence for overlapping ICT risk-management and incident-reporting requirements for financial entities in its scope. Assess any residual NIS2 obligations separately; do not duplicate DORA controls or reporting duties.
- **GDPR Article 32:** Security of processing, including appropriate confidentiality, integrity, availability and resilience measures.
- **ISO 27001:2022 Annex A:** A.8.2 (privileged access), A.8.5 (secure authentication), A.8.9 (configuration management), A.8.12 (data leakage prevention), A.8.15 (logging), A.8.24 (cryptography).

## Success Criteria
1. **Infrastructure as Code:** Terraform deploys the baseline environment consistently.
2. **Guardrails as Code:** Prevent misconfigurations (public buckets, unencrypted volumes) using AWS Config, SCPs and IAM policies.
3. **Centralized Logging:** CloudTrail and VPC Flow Logs are stored securely with restricted access and integrity protections.
4. **Cost Visibility:** A documented estimate of monthly baseline costs, with assumptions and region identified.
5. **Governance:** A GDPR DPIA screening/assessment and a DORA ICT third-party register prepared for the cloud service.

## Scope
- In scope: AWS Organizations baseline, S3 log archive, CloudTrail, GuardDuty, IAM identity and access baseline.
- Out of scope: Actual application workloads, on-premises networking (VPN/Direct Connect), physical datacenter security.

This is a portfolio case study. It does not determine the regulatory status of a real organisation or establish that a live AWS environment has been deployed.
