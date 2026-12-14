[🇫🇷 Lire en Français](post-quantum-cryptography-readiness_fr.md) | 🇬🇧 English Version

# Post-Quantum Cryptography Readiness

## Why It Matters
Long-lived data and code-signing keys are exposed to "harvest now, decrypt later" risk. BSI C5:2026 explicitly considers post-quantum and confidential computing in its updated criteria. Cloud providers and customers should plan a cryptographic inventory and migration roadmap.

## Inventory
- TLS endpoints and certificates.
- VPN and remote-access gateways.
- PKI, code-signing and document-signing keys.
- Database and storage encryption.
- Key-management systems and HSM dependencies.

## Migration Principles
- Prefer crypto-agility: separate algorithm choice from application code.
- Plan hybrid modes where vendors support them.
- Prioritize long-lived confidentiality and signing use cases.
- Track ANSSI, BSI and NIST guidance and vendor roadmaps.

## Mapping to Lab 2
- Inventory TLS and KMS usage in Terraform.
- Document certificate and key lifetimes.
- Add crypto-agility requirements to vendor questionnaires.
- Record migration owners and target dates.
