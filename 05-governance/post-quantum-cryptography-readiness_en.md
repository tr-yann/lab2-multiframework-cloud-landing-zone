[Lire en Français](post-quantum-cryptography-readiness_fr.md) | English Version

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


## Interim cryptographic risk measures following the December 2026 ANSSI notice

ANSSI has reiterated the need to accelerate the transition to post-quantum cryptography. As a precaution during the transition, it also recommends increasing the parameter sizes of elliptic-curve and RSA-based mechanisms where this can be implemented faster than the post-quantum migration. Treat this as a temporary risk-reduction measure, not as a substitute for post-quantum migration.

For this landing-zone programme:

- Inventory RSA and elliptic-curve use across TLS, VPN, PKI, signing, key exchange, certificates, HSMs and managed cloud services.
- Identify protocol versions, algorithm suites, key or parameter sizes, certificate lifetimes, cryptographic dependencies and data-retention periods.
- Prioritise long-lived confidential data, trust anchors, firmware and software-signing systems, and systems with long replacement cycles.
- Ask suppliers for supported post-quantum and hybrid migration roadmaps, interoperability constraints and tested upgrade paths.
- Where the responsible cryptographic authority and product support permit, assess a temporary increase in RSA and elliptic-curve parameter sizes. Record the chosen parameters and rationale against current ANSSI guidance; do not invent local key-size thresholds.
- Define milestones, owners, dependencies, testing, rollback and retirement dates for legacy algorithms.
- Reassess the plan when ANSSI publishes updated technical guides.

A larger RSA or elliptic-curve parameter does not make the underlying mechanism post-quantum secure. Maintain separate controls for the interim uplift and the eventual migration. Validate compatibility, performance, protocol support and certification constraints before production changes.
