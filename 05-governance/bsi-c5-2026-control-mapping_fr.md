[🇬🇧 Read in English](bsi-c5-2026-control-mapping_en.md) | 🇫🇷 Version Française

# Correspondance BSI C5:2026

## Périmètre
Le Cloud Computing Compliance Criteria Catalogue (C5) est le référentiel allemand du BSI pour les services cloud sécurisés. C5:2026 remplace C5:2020, renforce les critères de multi-tenance et de souveraineté, et introduit des sous-critères. Il s'adresse aux fournisseurs cloud professionnels, auditeurs et clients.

## Domaines clés
- IAM et gestion des accès.
- Cryptographie et gestion des clés.
- Journalisation, supervision et réponse aux incidents.
- Continuité d'activité et disponibilité.
- Chaîne d'approvisionnement et sous-traitants.
- Multi-tenance et isolation des locataires.

## Correspondance avec la Landing Zone Lab 2

| Domaine C5 | Contrôle Lab 2 | Preuve |
|---|---|---|
| IAM | Moindre privilège, MFA, accès par rôles | Politique IAM, configuration SSO/MFA |
| Cryptographie | Chiffrement S3, KMS/CMK, TLS 1.2+ | Configuration Terraform, politique TLS |
| Journalisation et supervision | CloudTrail, Config, GuardDuty, SIEM central | Ressources Terraform, rétention |
| Réponse aux incidents | Runbooks, escalade, revue post-incident | Playbook, registre incidents |
| Continuité | Multi-AZ, sauvegardes, tests de restauration | Politique de sauvegarde, test |
| Chaîne d'approvisionnement | Inventaire sous-traitants, clauses | Registre fournisseurs, contrats |
| Multi-tenance | Isolation des comptes, pas d'identifiants partagés | Schéma des comptes, frontières IAM |

## Checklist de préparation
- Confirmer le périmètre C5:2026 et les sous-critères retenus.
- Aligner les contrôles sur les preuves ISO 27001 et SOC 2.
- Documenter l'isolation multi-locataire et la souveraineté.
- Valider avec un auditeur C5.
