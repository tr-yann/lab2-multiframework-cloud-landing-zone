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


## December 2026 ANSSI update and elliptic-curve transition

ANSSI's 4 December 2026 notice reiterates that recent theoretical cryptanalysis results do not create an immediate practical break of deployed cryptography. It nevertheless calls for accelerated post-quantum migration, hybridisation, crypto-agility and the use of the highest appropriate security parameter sets. ANSSI's stated objective is to migrate sensitive systems to post-quantum cryptography by the end of 2030 and to avoid deploying products without PQC after that date.

Elliptic-curve cryptography (ECC), including conventional key-establishment and signature mechanisms, is not post-quantum cryptography. Increasing a conventional ECC key or curve parameter does not make it quantum-resistant. ECC may remain as the classical component of a hybrid mechanism during transition, but it must not be labelled as the post-quantum component.

For this landing-zone programme:

- Inventory elliptic-curve use first, including ECDH/ECDHE, ECDSA, X25519, Ed25519, TLS, VPN, PKI, certificates, code and firmware signing, HSMs and managed cloud services.
- Record algorithms, protocol versions, parameter sets, certificate and key lifetimes, dependencies, data-retention periods, system owners and supplier dependencies.
- Identify long-lived confidential data, trust anchors, firmware and software-signing systems, and systems with long replacement cycles.
- Prioritise migration of sensitive use cases to standardised post-quantum mechanisms, using hybrid key establishment and/or hybrid signatures where supported and appropriate.
- Preserve the conventional ECC mechanism only as the classical component of a properly designed hybrid construction; do not describe larger ECC parameters as PQC.
- Select the highest appropriate security parameter sets for the chosen standardised mechanisms, following current ANSSI guidance and product support. Do not invent local key-size thresholds or modify standardised algorithm parameters.
- Require supplier roadmaps, interoperability evidence, implementation assurance, upgrade paths and crypto-agility.
- Define milestones, owners, dependencies, testing, rollback and retirement dates for legacy mechanisms. Include qualification and procurement milestones relevant to the organisation.
- Reassess the plan as ANSSI updates its technical guidance.

Validate compatibility, performance, protocol support, implementation security and certification constraints before production changes. Treat the 2030 objective as a transition-planning deadline, not as evidence that every product or use case can be migrated without engineering work.


## 18 December 2026 ANSSI update: reprioritise trust and identity

ANSSI's 18 December 2026 notice reinforces accelerated post-quantum migration and adds interim hardening guidance for conventional public-key mechanisms. It recommends, where applicable, elliptic-curve parameter sizes of at least 384 bits and RSA parameter sizes of at least 3072 bits, using larger supported parameters where possible. These are transitional measures for conventional cryptography; they are **not** post-quantum cryptography and do not replace migration to standardised PQC.

For this programme, update the migration sequence as follows:

- Bring trust services forward in the roadmap: certificate authorities, PKI, identity and authentication services, digital signatures, code and firmware signing, HSMs and hardware roots of trust. Plan certificate-authority transition early because procurement, interoperability and re-issuance can take substantial time.
- Adopt hybrid post-quantum key establishment in supported internet protocols as soon as compatibility and operational testing permit. Treat post-quantum certificate signatures separately: ANSSI notes that this area is not yet sufficiently mature for a blanket production migration, so apply its current interim signature guidance and track standards and vendor readiness.
- Maintain a risk-ranked cryptographic inventory rather than waiting for a perfect enterprise-wide inventory. Prioritise sensitive data with long confidentiality or integrity requirements, internet-facing services, critical business applications, identity infrastructure and systems with long hardware lifecycles.
- For every critical asset, record algorithms and parameters, protocol and certificate dependencies, key/certificate lifetime, data-retention horizon, owner, supplier, upgrade path, operational constraints and target milestone. Do not record secret key material.
- Run parallel workstreams for discovery, supplier engagement, architecture, testing, procurement and migration. Require technical evidence from suppliers: supported standards and protocol versions, product/firmware roadmap, interoperability results, validated implementation information, upgrade and rollback procedures, and end-of-support dates.
- Triage non-upgradable systems explicitly. Record why an upgrade is unavailable, the business and safety impact, compensating controls (for example restricted connectivity, segmentation, monitoring and controlled access), replacement options, residual risk owner and review date. Segmentation reduces reachability; it does not repair the cryptographic weakness.
- Fund the programme through staged business cases covering discovery, engineering, certificate and key infrastructure, HSM capacity, testing, vendor costs, legacy replacement and operational change. Report progress and residual exposure to executive governance, not only inventory gaps.
- Do not rush untested mass key rotation, certificate replacement or cipher-suite changes. Test interoperability, performance, availability, recovery and rollback in representative environments before production rollout.

This lab is a planning and governance artefact, not a deployed migration. Its milestones and control evidence must be populated for the actual organisation and validated against current ANSSI, NIST and applicable sector guidance.

## Sources
- [ANSSI: Courbes elliptiques et transition post-quantique (18 December 2026)](https://cyber.gouv.fr/actualites/courbes-elliptiques-et-transition-post-quantique/)
- [ANSSI: Post-quantum cryptography FAQ](https://cyber.gouv.fr/enjeux-technologiques/cryptographie-post-quantique/faq-pqc/)
- [NSA: Immediate transition to post-quantum cryptography (2 December 2026)](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/)
- [NISTIR 8547: Transition to Post-Quantum Cryptography Standards](https://doi.org/10.6028/NIST.IR.8547)


## Executive reprioritisation: trust roots and certificate lifecycle

The 18 December 2026 Dark Reading report describes CISOs bringing trust infrastructure forward in their migration plans: certificate authorities, public-key infrastructure, digital signatures, identity, code signing and firmware signing. It also reports accelerated browser and cloud-provider certificate changes. Treat these as planning signals, then verify every date and product-specific requirement directly against the relevant vendor's current policy before changing production certificates.

For this landing-zone work, add an immediate trust-root workstream alongside data-in-transit and long-lived-data protection:

- Identify public and private certificate authorities, root and intermediate certificates, TLS termination points, workload identities, service-to-service authentication, VPNs, code and firmware-signing chains, HSMs and managed key services.
- Build a certificate dependency map: issuer, key type and size, signature algorithm, relying services, renewal/expiry date, trust store, owner, vendor, replacement path and outage impact. Do not assume a certificate inventory alone identifies all cryptographic use.
- Confirm which trust chains and key types are affected by each browser, operating-system, cloud or partner policy change. Distinguish public root stores from privately managed trust stores; scope differs.
- Prioritise CA and trust-anchor transition early because downstream certificates and services depend on them. Plan re-issuance, dual operation, interoperability tests, rollback and customer communication.
- Run parallel tracks for hybrid key establishment and conventional signature hardening. The ANSSI's interim parameter guidance is not PQC; certificate-signature migration has distinct maturity and compatibility constraints.
- Avoid emergency bulk replacement based solely on media reports. The Dark Reading report does not disclose the full technical details or severity of the reported weaknesses. Follow current ANSSI, NIST and vendor advisories, preserve cryptographic agility and base changes on verified product exposure.

The report is a strategic signal, not a substitute for technical advisories. The UK NCSC has separately stated that its advice remains to migrate on the existing recommended timetable and that the theoretical lattice research does not threaten standardised ML-KEM and ML-DSA in practical terms. Keep that distinction explicit: assess conventional ECC and trust-root exposure separately from the security of standardised post-quantum algorithms.

## Additional sources
- [Dark Reading: How CISOs Are Compressing Post-Quantum Migration Plans (18 December 2026)](https://www.darkreading.com/cybersecurity-operations/how-ciso-compressing-post-quantum-migration-plans)
- [UK NCSC: Statement on recent post-quantum cryptography research (1 December 2026)](https://www.ncsc.gov.uk/sites/default/files/2026-12/NCSC-statement-on-recent-post-quantum-cryptography-research_1.pdf)
- [ANSSI: Courbes elliptiques et transition post-quantique (18 December 2026)](https://cyber.gouv.fr/actualites/courbes-elliptiques-et-transition-post-quantique/)
