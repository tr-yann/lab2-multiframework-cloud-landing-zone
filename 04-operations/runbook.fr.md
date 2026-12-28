[Read in English](runbook_en.md) | Version Française

# Runbook opérationnel : opérations de la Landing Zone

## 1. Objet et périmètre du déploiement
Ce runbook décrit un exercice contrôlé de déploiement du socle Terraform du Lab 2. Utilisez un compte AWS sandbox isolé et autorisé, sauf si un changement en production a fait l'objet d'une approbation distincte. Le dépôt constitue une implémentation de référence ; l'exécution de ces étapes ne prouve ni le déploiement d'un environnement réel ni sa conformité.

## 2. Prérequis
- Confirmer l'autorisation écrite, l'identifiant du compte AWS, la région cible et la fenêtre de déploiement.
- Utiliser un profil AWS IAM Identity Center/SSO approuvé par l'organisation ou un rôle temporaire disposant uniquement des permissions nécessaires au plan Terraform revu. Ne pas utiliser le compte root, des identifiants partagés ou des privilèges administrateur étendus par facilité.
- Exiger le MFA pour l'opérateur humain. Vérifier l'identité et le compte actifs avant Terraform :
  `aws sts get-caller-identity`
- Utiliser la version Terraform et les contraintes de providers déclarées dans le dépôt. Examiner toute modification de provider ou de module avant exécution.
- Protéger l'état Terraform et les fichiers de plan. Ils peuvent contenir des informations sensibles sur l'infrastructure ou des secrets. Ne pas les versionner ni les placer dans le dossier de preuves sans assainissement.

## 3. Validation et planification
Depuis le répertoire d'implémentation :

```bash
cd 03-implementation
terraform fmt -check -recursive
terraform init
terraform validate
terraform plan -out=plan.out
```

Examiner le plan complet avant toute application. Confirmer le compte, la région, le périmètre des ressources, les permissions IAM, la journalisation, le chiffrement, l'exposition réseau, le coût estimé et toute action destructive ou de remplacement. Obtenir l'approbation de changement exigée par l'environnement.

## 4. Application du plan approuvé
Uniquement après approbation du plan et du changement :

```bash
terraform apply plan.out
```

Ne pas appliquer un plan devenu obsolète après une modification de la configuration, de l'identité, du compte ou de l'environnement cible. Générer et examiner un nouveau plan.

## 5. Vérifications après déploiement
- Confirmer le compte et la région déployés.
- Vérifier les ressources et paramètres de sécurité attendus au moyen des API AWS ou de la console.
- Contrôler CloudTrail et les autres destinations de journalisation configurées.
- Confirmer le chiffrement, les restrictions d'accès, les contrôles réseau et les paramètres de sauvegarde des ressources concernées.
- Consigner les dérogations, erreurs de déploiement et risques résiduels.
- Conserver le SHA du commit, la version Terraform, la référence du plan, l'approbation, les sorties de commande et les preuves de vérification. Expurger les identifiants de compte et les détails d'infrastructure sensibles avant toute publication.

## 6. État, retour arrière et suppression
L'état Terraform local du lab est réservé à un usage de démonstration contrôlé. Le protéger par des contrôles d'accès au système de fichiers et un chiffrement appropriés. Pour tout environnement partagé ou de production, utiliser un backend distant approuvé par l'organisation, avec contrôle d'accès, chiffrement, versionnage, verrouillage et procédures de restauration.

En cas d'échec du déploiement, arrêter et examiner le plan et l'état avant toute nouvelle action. Ne pas supprimer manuellement des ressources ni élargir les permissions IAM pour forcer la réussite. Utiliser un plan correctif revu ou la procédure de retour arrière approuvée.

N'exécuter `terraform destroy` que dans le compte sandbox isolé, après avoir confirmé que toutes les ressources du plan de destruction appartiennent à cet exercice et qu'aucun service partagé ou critique pour l'activité ne sera affecté.

## 7. Revue opérationnelle
Examiner la dérive de configuration, les accès, les journaux, les preuves de sauvegarde et de reprise, les coûts et les dérogations approuvées selon la périodicité définie par le responsable du service. Une validation ou un déploiement Terraform réussi ne démontre ni conformité réglementaire, ni aptitude à la production, ni efficacité opérationnelle.
