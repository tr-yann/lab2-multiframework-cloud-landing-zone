[🇬🇧 Read in English](adr-001-landing-zone_en.md) | 🇫🇷 Version Française

# ADR-001 : Architecture de la Landing Zone

## Statut
Accepté

## Contexte
Besoin d'une fondation cloud satisfaisant NIS2, DORA, le RGPD et l'ISO 27001 avant la migration des charges de travail. La conception doit être reproductible, auditable et maîtrisée en termes de coûts.

## Décision

### 1. Structure des Comptes
- **Compte de Gestion (Management) :** Facturation, AWS Organizations, SCPs.
- **Compte d'Archivage des Logs (Log Archive) :** Stockage immuable pour CloudTrail et Config (conservation des enregistrements DORA Art.10).
- **Compte de Sécurité (Security) :** GuardDuty, Security Hub, agrégation des résultats.
- **Comptes de Charges de Travail (Workloads) :** Production, Staging, Dev (séparés par environnement).

**Justification :** L'Art.10 de DORA exige la conservation des enregistrements ; l'Art.21(2)(b) de NIS2 exige la détection des incidents. La journalisation centralisée dans un compte dédié empêche une charge de travail compromise de supprimer ses propres logs.

### 2. Base d'Identité
- MFA obligatoire sur le compte root.
- IAM Identity Center (SSO) avec MFA obligatoire.
- Aucune clé d'accès à longue durée de vie pour les utilisateurs humains.
- Politiques de moindre privilège via SCPs.

**Justification :** ISO 27001 A.8.5 (authentification sécurisée), NIS2 Art.21(2)(a).

### 3. Garde-fous (SCPs + AWS Config)
- Interdire les buckets S3 publics.
- Interdire le stockage non chiffré (S3, EBS, RDS).
- Interdire la désactivation de CloudTrail.
- Exiger le MFA pour les actions IAM.

**Justification :** ISO 27001 A.8.12 (fuite de données), A.8.24 (cryptographie), A.8.15/8.16 (journalisation), A.8.2 (accès privilégiés).

### 4. Journalisation
- CloudTrail (toutes régions, org trail) -> Compte d'archivage.
- VPC Flow Logs -> CloudWatch Logs -> S3.
- Rétention : 1 an à chaud, 7 ans à froid (conservation DORA).

**Justification :** NIS2 Art.21(2)(b), DORA Art.10, ISO 27001 A.8.15/8.16.

## Conséquences
- **Positives :** Reproductible, auditable, mappé aux frameworks, évolutif pour de futures charges de travail.
- **Négatives :** Complexité de configuration initiale, difficulté de débogage des SCPs.
- **Atténuation :** Modules Terraform, processus d'exception documenté.

## Alternatives Rejetées
- **Compte Unique :** Aucun confinement du rayon d'impact, échoue aux exigences de ségrégation NIS2/DORA.
- **Configuration Manuelle :** Non reproductible, non auditable.
- **AWS Control Tower :** Viables, mais moins transparent pour un lab de portfolio ; choix de Terraform personnalisé pour démontrer des compétences pratiques en IaC.

