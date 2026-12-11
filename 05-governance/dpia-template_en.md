[🇫🇷 Lire en Français](dpia-template_fr.md) | 🇬🇧 English Version

# Data Protection Impact Assessment (DPIA) Template

## 1. Processing Description
- **Purpose**: [e.g., Investment services client onboarding]
- **Data categories**: [Identity, financial, investment profile]
- **Data subjects**: [Clients, prospects]
- **Recipients**: [Cloud provider (AWS), KYC provider]
- **Retention**: [Duration per GDPR Art.5(1)(e) and DORA Art.10]

## 2. Necessity and Proportionality
- **Legal basis**: [Contract, legal obligation]
- **Data minimization**: [Fields collected, justification]

## 3. Risks to Rights and Freedoms
| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Unauthorized access | Medium | High | Encryption (A.8.24), MFA (A.8.5) |
| Data loss | Low | High | Backup, redundancy |
| Excessive retention | Medium | Medium | Lifecycle policy |

## 4. Measures Envisaged
- **Technical**: Encryption, access control, logging.
- **Organizational**: DPIA review annually, DPO sign-off.
- **Framework mapping**: GDPR Art.32, ISO 27001 A.8.24, NIS2 Art.21(2)(h).

