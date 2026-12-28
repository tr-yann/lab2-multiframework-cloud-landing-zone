# Lab 2: Multi Framework Baseline Cloud Landing Zone

[English](#english-version) | [Français](#french-version)

<a id="english-version"></a>

English Version (Scroll down for French Version)

## Business Problem
A fictional financial-services organisation is preparing AWS workloads for a governed landing zone. DORA applicability must be assessed for the relevant financial entity; any NIS2 applicability must be determined separately against the entity classification and applicable national law. The landing zone is designed to support selected security, privacy and resilience controls; it does not establish regulatory compliance by itself.

## Key Features
- **Security baseline as code:** Terraform modules define selected AWS controls for S3, CloudTrail, IAM and GuardDuty. Deployment, configuration and effectiveness require environment-specific validation and evidence.
- **Guardrails as Code:** Selected AWS Config rules illustrate detection of public storage, missing encryption settings and logging gaps; coverage is limited to the rules implemented in this lab.
- **Governance Templates:** Includes a Data Protection Impact Assessment (DPIA) template and a DORA ICT Third-Party Register.
- **Cost Visibility:** Detailed monthly cost estimate for the baseline environment.

## Repository Structure
- `01-context/`: Business problem and scope.
- `02-architecture/`: Architecture Decision Records (ADRs).
- `03-implementation/`: Terraform modules and cost estimates.
- `04-operations/`: Runbook for guardrail exceptions.
- `05-governance/`: DPIA and DORA registers.

## Additional language resource / Ressource linguistique complémentaire

- [Audit-log encryption and KMS assurance (EN)](05-governance/audit-log-encryption-assurance.en.md)
- [Assurance du chiffrement des journaux et de KMS (FR)](05-governance/audit-log-encryption-assurance.fr.md)

- [Cost estimate (EN)]([English](03-implementation/cost-estimate.en.md) | [Français](03-implementation/cost-estimate.fr.md))
- [Estimation des coûts (FR)](03-implementation/cost-estimate.fr.md)
- [Post-quantum cryptography readiness (EN)](05-governance/post-quantum-cryptography-readiness.en.md)
- [Préparation à la cryptographie post-quantique (FR)](05-governance/post-quantum-cryptography-readiness.fr.md)


---

<details>
<summary><b>Cliquez ici pour lire la version française</b></summary>

<br>

<a id="french-version"></a>
# Lab 2 : Zone de Transit Cloud (Landing Zone) Multi Frameworks

## Le Problème Métier
Une organisation fictive de services financiers prépare des charges de travail AWS dans une landing zone gouvernée. L’applicabilité de DORA doit être évaluée pour l’entité financière concernée ; toute applicabilité de NIS2 doit être déterminée séparément au regard de la classification de l’entité et du droit national applicable. La landing zone vise à soutenir certains contrôles de sécurité, de protection des données et de résilience ; elle ne démontre pas à elle seule la conformité réglementaire.

## Fonctionnalités Clés
- **Socle de sécurité as Code :** Les modules Terraform définissent certains contrôles AWS pour S3, CloudTrail, IAM et GuardDuty. Le déploiement, la configuration et l’efficacité nécessitent une validation et des preuves adaptées à l’environnement.
- **Garde-fous as Code :** Certaines règles AWS Config illustrent la détection de stockages publics, de paramètres de chiffrement manquants et de lacunes de journalisation ; la couverture reste limitée aux règles implémentées dans ce laboratoire.
- **Modèles de Gouvernance :** Inclut un modèle d'AIPD (RGPD) et un Registre des Tiers TIC (DORA).
- **Visibilité des Coûts :** Estimation détaillée des coûts mensuels.

## Structure du Répertoire
- `01-context/` : Problème métier et périmètre.
- `02-architecture/` : Décisions d'Architecture (ADR).
- `03-implementation/` : Modules Terraform et estimations de coûts.
- `04-operations/` : Runbook pour les exceptions de garde-fous.
- `05-governance/` : Modèles AIPD et registres DORA.

</details>

## Advanced threat and resilience assurance / Assurance des menaces et de la résilience

- [Advanced threat and resilience assurance (EN/FR)](docs/ADVANCED_THREAT_AND_RESILIENCE_ASSURANCE.en-fr.md)

## Governance and leadership resources

- [Cloud platform governance (EN)](05-governance/cloud-platform-governance.en.md)
- [Cloud platform governance (FR)](05-governance/cloud-platform-governance.fr.md)
