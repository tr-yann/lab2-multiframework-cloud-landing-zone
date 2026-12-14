[🇬🇧 Read in English](cloud-shared-responsibility-assurance_en.md) | 🇫🇷 Version Française

# Responsabilité Partagée Cloud et Assurance Client

## 1. Matrice de responsabilité partagée

| Modèle | Responsabilité fournisseur | Responsabilité client |
|---|---|---|
| IaaS | Infrastructure physique, hyperviseur, réseau dorsal | OS, middleware, runtime, applications, IAM, données, logs, patchs |
| PaaS | Runtime, middleware, OS, sécurité plateforme | Applications, identités, données, politiques d’accès, configuration |
| SaaS | Application, infrastructure, disponibilité | Accès utilisateurs, classification, intégrations, rétention, configuration |

## 2. Preuves d’assurance
- IAM : configuration SSO/MFA, rôles, revue trimestrielle des accès.
- Chiffrement : TLS, KMS/CMK, rotation des clés.
- Journalisation : CloudTrail/Activity Logs, rétention, ingestion SIEM, règles d’alerte.
- Vulnérabilités : rapports de scan, SLA, registre d’exceptions.
- Réponse aux incidents : playbooks, contacts, exercices, rapports post-incident.

## 3. Questionnaires de sécurité clients
- Tenir une bibliothèque de réponses réutilisable alignée ISO 27001, SOC 2 et TSC.
- Fournir synthèses de preuves, descriptions de contrôles, statut d’audit et plans de remédiation.
- Gérer NDA, partage de rapport, lettre d’audit et portail de confiance client.

## 4. Résidence des données UE
- Confirmer région et sous-traitants ; documenter mécanismes de transfert et lois locales.
- Pour clients publics/régulés, évaluer qualifications locales (BSI C5, SecNumCloud, ACN).
