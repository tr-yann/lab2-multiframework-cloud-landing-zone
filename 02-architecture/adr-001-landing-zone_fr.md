[Read in English](adr-001-landing-zone_en.md) | Version Française

# ADR-001 : Architecture de la landing zone

## Statut
Accepté

## Contexte
Une fondation cloud gouvernée est nécessaire avant la migration des charges de travail. La conception doit soutenir les obligations DORA de l'entité, les exigences du RGPD et les objectifs de contrôle de l'ISO 27001, tandis que toute applicabilité résiduelle de NIS2 est évaluée séparément. La conception doit être reproductible, auditable et maîtrisée en termes de coûts.

## Décision

### 1. Structure des comptes
- **Compte de gestion (Management Account) :** facturation, AWS Organizations et politiques de contrôle des services (SCP).
- **Compte d'archivage des journaux (Log Archive Account) :** stockage centralisé des journaux CloudTrail et AWS Config, protégé contre toute modification ou suppression non autorisée.
- **Compte de sécurité (Security Account) :** GuardDuty, Security Hub et agrégation des constats.
- **Comptes des charges de travail (Workload Accounts) :** production, préproduction et développement, séparés par environnement.

**Justification :** une journalisation centralisée et protégée soutient les capacités de gestion des risques TIC et de détection prévues par DORA, tout en réduisant la possibilité pour une charge de travail compromise d'altérer ses propres preuves. DORA ne prescrit pas une durée universelle de conservation de sept ans ; celle-ci doit être définie selon les exigences légales, réglementaires, contractuelles et opérationnelles applicables.

### 2. Socle d'identité
- Imposer le MFA au compte root et aux chemins d'accès privilégiés.
- Utiliser IAM Identity Center (SSO) avec une authentification gouvernée de manière centralisée.
- Éviter les clés d'accès à longue durée de vie pour les utilisateurs humains.
- Appliquer le moindre privilège et restreindre les actions administratives au moyen des SCP et des politiques IAM.

**Justification :** contrôles A.8.2 et A.8.5 de l'ISO 27001, ainsi que les exigences de protection et de prévention de l'article 9 de DORA.

### 3. Garde-fous (SCP et AWS Config)
- Interdire les buckets S3 publics, sauf exception documentée et approuvée.
- Interdire le stockage non chiffré lorsque le chiffrement est pris en charge et exigé par le socle de sécurité.
- Protéger CloudTrail et AWS Config contre toute désactivation ou suppression non autorisée.
- Exiger une authentification forte pour les actions privilégiées.

**Justification :** contrôles A.8.2, A.8.5, A.8.12, A.8.15, A.8.16 et A.8.24 de l'ISO 27001 ; articles 9 et 10 de DORA.

### 4. Journalisation
- Piste d'organisation CloudTrail sur toutes les régions activées -> compte Log Archive.
- VPC Flow Logs -> CloudWatch Logs et/ou S3, selon les besoins opérationnels.
- Définir les niveaux de conservation en fonction de la classification des données, des obligations légales et contractuelles, des besoins d'investigation et des coûts. Protéger l'intégrité des journaux et restreindre les accès.

**Justification :** capacités de détection prévues à l'article 10 de DORA et cadre global de gestion des risques TIC de l'entité ; contrôles A.8.15 et A.8.16 de l'ISO 27001. Ne pas présenter l'article 21, paragraphe 2, point b), de NIS2 comme une exigence directe de journalisation : cette disposition concerne le traitement des incidents.

## Conséquences
- **Positives :** reproductible, auditable, associé aux objectifs de contrôle et évolutif pour de futures charges de travail.
- **Négatives :** complexité initiale de configuration et effort de débogage des SCP.
- **Atténuation :** modules Terraform, politiques testées et processus d'exception documenté.

## Alternatives rejetées
- **Compte unique :** séparation des tâches et confinement du rayon d'impact plus faibles.
- **Configuration manuelle depuis la console :** difficile à reproduire et à auditer.
- **AWS Control Tower :** alternative managée pertinente ; Terraform personnalisé est retenu ici afin de rendre explicites les décisions d'architecture et d'implémentation dans ce lab de portfolio.
