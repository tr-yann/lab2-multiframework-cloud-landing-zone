[Lire en Français](dora-ict-register-template_fr.md) | English Version

# DORA Register of Information - ICT Third-Party Arrangements

This is a sample structure for the financial entity's Register of Information. It should cover contractual arrangements for the use of ICT services in accordance with DORA and the applicable technical standards. Do not limit the register to providers supporting critical or important functions.

| Field | Description | Example |
|---|---|---|
| Financial entity | Legal entity using the ICT service | Example Bank S.A. |
| ICT third-party service provider | Contracting legal entity | AWS EMEA SARL |
| Provider identifier | LEI or other applicable identifier | To be verified |
| Contract reference | Internal contract ID | AWS-2026-001 |
| ICT service | Service description and type | Cloud infrastructure hosting |
| Service recipient / business function | Function or business line using the service | Digital banking platform |
| Critical or important function | Whether the service supports a critical or important function, with rationale | Yes - customer payment processing |
| Service locations | Data storage and processing locations, including relevant support access | eu-west-3; support locations to be confirmed |
| Subcontracting chain | Relevant ICT subcontractors and service chain | Provider and material subcontractors |
| Data categories | Personal, financial, confidential and other data categories | Customer personal and transaction data |
| Contract dates | Start, renewal, termination and notice periods | To be completed |
| Audit and access rights | Contractual audit, inspection, access and cooperation rights | DORA Article 30 clauses to be assessed |
| Security and incident terms | Security requirements, incident support and notification terms | Contract schedule reference |
| Exit and termination | Exit strategy, transition support, data return/deletion and portability | Tested migration and exit plan |
| Concentration and substitutability | Dependency, concentration risk and available alternatives | Multi-region design; alternatives assessed |
| Last review | Date, owner and evidence reference | 2026-12-10; owner to be assigned |

## Governance Notes
- DORA Article 28 requires financial entities to maintain and update a Register of Information covering contractual arrangements on the use of ICT services.
- DORA Articles 28-30 address third-party risk, assessment, contractual arrangements, access and audit rights, subcontracting and exit-related requirements. Map each requirement to the relevant contract and evidence; do not cite Article 30 as a generic audit-rights clause without checking the actual provision.
- Identify which services support critical or important functions and apply the corresponding assessment, contractual and exit requirements.
- Assess concentration risk, substitutability, subcontracting chains, data locations and the ability to maintain services during provider failure or exit.
- The register is a governance record, not proof that the provider or arrangement is compliant. Validate entries against signed contracts, service schedules and current technical standards.
