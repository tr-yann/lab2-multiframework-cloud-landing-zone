[Read in English](context_en.md) | Version Française

# Contexte : Landing zone cloud intégrant la conformité

## Problématique métier
Le cas d'étude porte sur une entité financière française fictive relevant du champ d'application de DORA et susceptible d'être également identifiée comme entité essentielle ou importante au titre des dispositions françaises transposant NIS2. Pour les exigences qui se recoupent en matière de gestion des risques TIC et de notification des incidents, DORA constitue l'acte juridique sectoriel spécifique. Les obligations NIS2 résiduelles et les exigences nationales de coordination doivent être évaluées séparément. Le Conseil a approuvé la migration vers AWS, mais le RSSI exige la construction d'une landing zone sécurisée (structure multi-comptes, journalisation et garde-fous) avant tout déploiement en production.

## Contraintes réglementaires
- **DORA (règlement (UE) 2022/2554) :** gestion des risques TIC, protection et prévention, détection, réponse et rétablissement, ainsi que risque lié aux prestataires tiers TIC.
- **NIS2 (directive (UE) 2022/2555) :** DORA prévaut pour les exigences qui se recoupent en matière de gestion des risques TIC et de notification des incidents pour les entités financières relevant de son champ. Toute obligation NIS2 résiduelle doit être évaluée séparément ; ne pas dupliquer les contrôles ni les obligations de déclaration de DORA.
- **RGPD, article 32 :** sécurité du traitement, notamment mesures adaptées de confidentialité, d'intégrité, de disponibilité et de résilience.
- **ISO 27001:2022, annexe A :** A.8.2 (accès privilégiés), A.8.5 (authentification sécurisée), A.8.9 (gestion des configurations), A.8.12 (prévention des fuites de données), A.8.15 (journalisation), A.8.24 (cryptographie).

## Critères de réussite
1. **Infrastructure as Code :** Terraform déploie l'environnement de base de manière cohérente.
2. **Garde-fous as Code :** prévenir les mauvaises configurations (buckets publics, volumes non chiffrés) au moyen d'AWS Config, des SCP et des politiques IAM.
3. **Journalisation centralisée :** stocker CloudTrail et VPC Flow Logs de manière sécurisée, avec accès restreint et protection de l'intégrité.
4. **Visibilité des coûts :** documenter une estimation des coûts mensuels de base, avec les hypothèses et la région retenue.
5. **Gouvernance :** préparer l'analyse préalable/évaluation AIPD au titre du RGPD et un registre des prestataires tiers TIC au titre de DORA.

## Périmètre
- Inclus : socle AWS Organizations, archive S3 des journaux, CloudTrail, GuardDuty, socle de gestion des identités et des accès IAM.
- Exclus : charges de travail applicatives réelles, réseau sur site (VPN/Direct Connect), sécurité physique du datacenter.

Il s'agit d'un cas d'étude de portfolio. Il ne détermine pas le statut réglementaire d'une organisation réelle et ne prouve pas qu'un environnement AWS réel a été déployé.
