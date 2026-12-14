[🇬🇧 Read in English](secnumcloud-control-mapping_en.md) | 🇫🇷 Version Française

# Correspondance SecNumCloud 3.2 (ANSSI)

## Périmètre
SecNumCloud est la qualification ANSSI pour les services cloud de confiance. La version 3.2 comporte 37 exigences couvrant l'architecture de sécurité, les procédures opérationnelles, la vérification du personnel, l'intégrité de la chaîne d'approvisionnement et la gouvernance d'entreprise. Elle est conçue pour les fournisseurs souverains de l'UE et exclut en pratique les hyperscalers non européens.

## Domaines d'exigences clés
- Souveraineté des données et localisation du siège du fournisseur dans l'UE.
- Chiffrement, gestion des clés et réversibilité des données.
- Vérification des administrateurs, postes dédiés et contraintes de localisation.
- Gestion des incidents, continuité et tests d'intrusion réguliers.
- Intégrité de la chaîne d'approvisionnement et contrôle des sous-traitants.

## Correspondance avec la Landing Zone Lab 2

| Domaine SecNumCloud | Contrôle Lab 2 | Preuve |
|---|---|---|
| Localisation et souveraineté | Région AWS eu-west-3 (Paris), pas de réplication hors région sans validation | Configuration Terraform, schéma de flux |
| Chiffrement et gestion des clés | Chiffrement S3, KMS/CMK, TLS obligatoire | Configuration Terraform, politique de clés |
| IAM et accès privilégiés | Moindre privilège, MFA, pas de clés longue durée | Politique IAM, configuration IdP |
| Journalisation et supervision | CloudTrail, Config, GuardDuty, archive centrale des logs | Ressources Terraform, politique de rétention |
| Réponse aux incidents | Runbooks, escalade, préparation forensique | Playbook, liste de contacts, test |
| Sauvegarde et réversibilité | Versioning, cycle de vie, procédure d'export | Politique de sauvegarde, test de restauration, plan de sortie |
| Chaîne d'approvisionnement | Inventaire des sous-traitants, clauses de sécurité | Registre fournisseurs, clauses contractuelles |

## Checklist de préparation
- Confirmer l'actionnariat et la gouvernance dans l'UE.
- Documenter la localisation, les sous-traitants et les transferts.
- Produire les preuves chiffrement, IAM, journalisation et réponse aux incidents.
- Fournir le plan de réversibilité et de sortie.
- Valider avec un auditeur qualifié et les exigences ANSSI.
