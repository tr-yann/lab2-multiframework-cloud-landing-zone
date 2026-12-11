[🇬🇧 Read in English](context_en.md) | 🇫🇷 Version Française

# Contexte : Zone de Transit Cloud (Landing Zone) Intégrée

## Le Problème Métier
Une "entité essentielle" au sens de NIS2 (secteur financier) doit migrer ses charges de travail vers AWS. Le Conseil a approuvé la migration, mais le CISO a exigé qu'une "Landing Zone" sécurisée (structure multi-comptes de base, journalisation et garde-fous) soit construite avant le déploiement de toute charge de travail en production.

## Contraintes Réglementaires
- **NIS2 Article 21** : Exige des mesures techniques et organisationnelles de base (MFA, chiffrement, journalisation).
- **DORA Article 9** : Exige la protection et la prévention (cadre de gestion du risque TIC).
- **RGPD Article 32** : Exige la sécurité du traitement (chiffrement, confidentialité, résilience).
- **ISO 27001:2022 Annexe A** : Spécifiquement A.8.2 (Accès privilégiés), A.8.5 (Authentification), A.8.9 (Configuration), A.8.12 (Fuite de données), A.8.15 (Journalisation), A.8.24 (Cryptographie).

## Critères de Succès
1. **Infrastructure as Code :** Terraform déploie l'environnement de base de manière cohérente.
2. **Garde-fous as Code :** Prévenir les erreurs de configuration (buckets publics, volumes non chiffrés) automatiquement via AWS Config et les politiques IAM.
3. **Journalisation Centralisée :** CloudTrail et VPC Flow Logs stockés de manière sécurisée avec des accès restreints.
4. **Visibilité des Coûts :** Estimation détaillée du coût mensuel de base.
5. **Gouvernance :** Une AIPD (RGPD) et un Registre des Tiers TIC (DORA) prêts pour le fournisseur cloud.

## Périmètre
- **Inclus** : Base d'AWS Organizations, archive des logs S3, CloudTrail, GuardDuty, politique de mot de passe IAM.
- **Exclus** : Charges de travail applicatives réelles, réseau sur site (VPN/DirectConnect), sécurité physique du datacenter.

