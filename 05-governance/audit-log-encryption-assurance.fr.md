# Chiffrement et assurance du transport des journaux d'audit

## Objectif

La landing zone utilise désormais une clé AWS KMS dédiée et gérée par le client pour l'archive d'audit S3 et le chiffrement des fichiers de journaux CloudTrail. La rotation automatique est activée, le délai de récupération avant suppression de la clé est de 30 jours et une déclaration réservée au compte racine conserve l'administration de la clé au niveau du compte. L'autorisation du service CloudTrail est limitée au compte source et à l'ARN du trail attendus.

La politique du bucket refuse également les requêtes S3 qui ne sont pas protégées par TLS. Les contrôles existants sont conservés : versionnement, quatre paramètres S3 Block Public Access, journalisation CloudTrail multi-région et validation de l'intégrité des fichiers de journaux.

## Contrôles d'assurance

| Contrôle | Implémentation | Assertion automatisée |
|---|---|---|
| Clé de chiffrement dédiée | aws_kms_key.log_archive | Présence de la ressource |
| Rotation | enable_key_rotation = true | Test Terraform |
| Délai de récupération de la clé | 30 jours | Test Terraform |
| Administration de la clé | Principal racine du compte | Revue de politique |
| Chiffrement CloudTrail | kms_key_id | Test Terraform |
| Chiffrement S3 par défaut | aws:kms et ARN de la clé | Test Terraform |
| Accès du service CloudTrail | Conditions sur le compte source et l'ARN du trail | Revue de politique |
| Confidentialité du transport | Refus explicite lorsque aws:SecureTransport vaut false | Test Terraform |

## Considérations de conception et limites

- La rotation KMS ne rechiffre pas les données historiques ; AWS KMS conserve les éléments cryptographiques antérieurs nécessaires au déchiffrement.
- La suppression de la clé reste une action administrative destructive après le délai d'attente. Un déploiement en production doit ajouter approbation des changements, contrôles d'urgence et politique de conservation ou de gel juridique.
- La politique constitue un socle pédagogique mono-compte et mono-région. Les trails d'organisation multi-comptes nécessitent une conception distincte des politiques de compte et d'organisation.
- Le nom du bucket et celui du trail CloudTrail sont fixes pour ce laboratoire. Des modules réutilisables doivent paramétrer les noms et valider les limites de compte et de région.
- Les tests avec fournisseur simulé vérifient les assertions de configuration sur le modèle de plan ; ils ne prouvent ni l'évaluation IAM réelle, ni la livraison CloudTrail, ni les autorisations KMS, ni la reprise opérationnelle.
- Aucun déploiement dans un compte AWS ni test réel de livraison CloudTrail n'est revendiqué.

## Recette opérationnelle avant production

1. Revoir la politique de clé KMS par rapport à l'ARN réel du trail et au compte.
2. Appliquer dans un compte hors production avec un rôle de déploiement approuvé.
3. Confirmer l'état de CloudTrail et la livraison effective vers le préfixe S3 prévu.
4. Vérifier les métadonnées de chiffrement et l'ARN KMS des objets de journaux livrés.
5. Tester le refus des accès sans TLS et confirmer que la livraison CloudTrail légitime reste fonctionnelle.
6. Confirmer la rotation, la supervision, les alertes, la sauvegarde/conservation, la protection contre la suppression et les procédures d'urgence.
7. Enregistrer les preuves, le responsable, la date, l'environnement et l'approbation du changement.

Il s'agit d'une configuration de référence renforcée, et non d'une certification de conformité ou d'une attestation d'assurance de production.
