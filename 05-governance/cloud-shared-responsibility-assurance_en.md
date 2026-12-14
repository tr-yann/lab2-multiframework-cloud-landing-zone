[🇫🇷 Lire en Français](cloud-shared-responsibility-assurance_fr.md) | 🇬🇧 English Version

# Cloud Shared Responsibility & Customer Assurance

## 1. Shared Responsibility Matrix

| Model | Provider responsibility | Customer responsibility |
|---|---|---|
| IaaS | Physical infrastructure, hypervisor, network backbone | OS, middleware, runtime, applications, IAM, data, logging, patches |
| PaaS | Runtime, middleware, operating system, platform security | Applications, identities, data, access policies, configuration |
| SaaS | Application, platform infrastructure, service availability | User access, data classification, integrations, retention, configuration |

## 2. Assurance Evidence
- IAM: SSO/MFA configuration, role assignments, quarterly access review.
- Encryption: TLS enforcement, KMS/CMK configuration, key rotation.
- Logging: CloudTrail/Activity Logs, retention, SIEM ingestion, alert rules.
- Vulnerability management: scan reports, SLAs, exception register.
- Incident response: playbooks, contacts, tabletop exercises, post-incident reports.

## 3. Customer Security Questionnaires
- Maintain a reusable answer library mapped to ISO 27001, SOC 2 and customer TSC questions.
- Provide evidence summaries, control descriptions, audit report status and remediation plans.
- Manage NDAs, report sharing, audit letter and customer trust portal.

## 4. EU Data Residency
- Confirm region and sub-processors; document transfer mechanisms and local laws.
- For public/regulated customers, assess local qualification requirements (BSI C5, SecNumCloud, ACN).
