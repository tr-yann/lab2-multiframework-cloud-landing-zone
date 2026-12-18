[Read in English](secnumcloud-control-mapping_en.md) | Version Française

# Correspondance SecNumCloud 3.2 (ANSSI)

## Périmètre
SecNumCloud est un référentiel de qualification de l'ANSSI applicable aux offres de services cloud. Ses exigences portent notamment sur l'architecture de sécurité, les procédures opérationnelles, les garanties relatives au personnel, l'intégrité de la chaîne d'approvisionnement, la gouvernance et les protections liées à la souveraineté. La qualification doit être évaluée au regard de la version applicable du référentiel et de l'offre de service concernée. Il ne faut pas déduire l'éligibilité ou l'inéligibilité du seul fait de la nationalité ou du siège du fournisseur. Il convient d'examiner sa structure juridique, son contrôle effectif, son exposition juridictionnelle, le périmètre du service et les preuves exigées par l'ANSSI.

## Principaux domaines d'exigences
- Localisation des données, souveraineté et juridictions applicables.
- Chiffrement, gestion des clés et réversibilité des données.
- Accès des administrateurs, garanties relatives au personnel et contraintes de localisation opérationnelle.
- Gestion des incidents, continuité et tests de sécurité.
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

## Checklist de préparation à la qualification
- Évaluer l'actionnariat, la structure juridique, le contrôle effectif et l'exposition juridictionnelle du fournisseur au regard des exigences ANSSI applicables.
- Documenter la localisation, les sous-traitants et les mécanismes de transfert.
- Produire les preuves relatives au chiffrement, à l'IAM, à la journalisation et à la réponse aux incidents.
- Fournir le plan de réversibilité et de sortie.
- Valider la correspondance avec un auditeur qualifié et les exigences ANSSI applicables.

*Cette correspondance constitue une aide à la préparation et non une évaluation de conformité SecNumCloud ni une preuve de qualification. La présence d'un contrôle dans la conception de la landing zone ne démontre pas que le service cloud lui-même est qualifié.*
