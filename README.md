# Lab 2: Multi Framework Baseline Cloud Landing Zone

[English](#english-version) | [Français](#french-version)

<a id="english-version"></a>

English Version (Scroll down for French Version)

## Business Problem
A NIS2 "essential entity" (financial sector) needs to migrate workloads to AWS. Before migration, a landing zone must be established with guardrails that satisfy NIS2, DORA, GDPR, and ISO 27001 Annex A controls; without slowing down delivery.

## Key Features
- **Compliance-Embedded Infrastructure:** Terraform code that put in places a secure AWS landing zone (S3, CloudTrail, IAM, GuardDuty).
- **Guardrails as Code:** AWS Config rules that automatically detect public buckets, unencrypted storage, and missing logging.
- **Governance Templates:** Includes a Data Protection Impact Assessment (DPIA) template and a DORA ICT Third-Party Register.
- **Cost Visibility:** Detailed monthly cost estimate for the baseline environment.

## Repository Structure
- `01-context/`: Business problem and scope.
- `02-architecture/`: Architecture Decision Records (ADRs).
- `03-implementation/`: Terraform modules and cost estimates.
- `04-operations/`: Runbook for guardrail exceptions.
- `05-governance/`: DPIA and DORA registers.

## Additional language resource / Ressource linguistique complémentaire

- [Cost estimate (EN)](03-implementation/cost-estimate.md)
- [Estimation des coûts (FR)](03-implementation/cost-estimate_fr.md)
- [Post-quantum cryptography readiness (EN)](05-governance/post-quantum-cryptography-readiness_en.md)
- [Préparation à la cryptographie post-quantique (FR)](05-governance/post-quantum-cryptography-readiness_fr.md)


---

<details>
<summary><b>Cliquez ici pour lire la version française</b></summary>

<br>

<a id="french-version"></a>
# Lab 2 : Zone de Transit Cloud (Landing Zone) Multi Frameworks

## Le Problème Métier
Une "entité essentielle" au sens de NIS2 (secteur financier) doit migrer ses charges de travail vers AWS. Avant la migration, une Landing Zone doit être établie avec des garde-fous (guardrails) qui satisfont NIS2, DORA, le RGPD et l'ISO 27001, sans ralentir la livraison.

## Fonctionnalités Clés
- **Infrastructure Intégrée :** Code Terraform qui implémente une Landing Zone AWS sécurisée.
- **Garde-fous as Code :** Règles AWS Config qui détectent automatiquement les buckets publics, le stockage non chiffré et l'absence de journalisation.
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

- [Advanced threat and resilience assurance (EN/FR)](docs/ADVANCED_THREAT_AND_RESILIENCE_ASSURANCE_EN_FR.md)

## Governance and leadership resources

- [Cloud platform governance (EN)](05-governance/cloud-platform-governance_en.md)
- [Cloud platform governance (FR)](05-governance/cloud-platform-governance_fr.md)
