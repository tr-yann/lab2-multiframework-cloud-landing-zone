[Read in English](retrospective_en.md) | Version Française

# Retour d'Expérience : Lab 2

## Ce qui a bien fonctionné
- **Conception guidée par l'ADR :** Rédiger la Décision d'Architecture (ADR) en premier a rendu l'écriture du code Terraform beaucoup plus rapide. Je savais exactement pourquoi je créais chaque ressource et comment elle se mappait à NIS2/DORA.
- **Cartographie des référentiels :** Relier certaines ressources Terraform aux références de contrôles améliore la traçabilité de conception. Cela ne démontre pas que l’infrastructure déployée satisfait les exigences réglementaires. L’applicabilité, la configuration, les résultats des tests et les preuves de contrôle doivent être examinés avant toute déclaration d’assurance.
- **Validation :** L'exécution de `terraform validate` a détecté une erreur de syntaxe de bloc imbriqué tôt, évitant ainsi des échecs de déploiement.

## Ce que je ferais différemment
- **AWS Organizations :** Pour une véritable séparation d'entreprise, j'utiliserais Terraform pour construire la structure réelle d'AWS Organizations (OU et SCPs) plutôt que de la simuler dans un seul compte pour ce lab.
- **Intégration CI/CD :** J'ajouterais un pipeline GitHub Actions pour exécuter `terraform plan` à chaque pull request afin d'imposer la revue par les pairs.

## Risques Résiduels
- Les modèles AIPD et DORA sont des cadres, pas encore remplis avec de vraies données fournisseurs.
- Le backend Terraform est actuellement local. En production, il doit être migré vers un backend S3 avec verrouillage DynamoDB pour éviter la corruption de l'état.

## Prochaines Étapes
- Passer au **Lab 3 : Pipeline de Détection et de Réponse** pour implémenter les capacités SecOps et de déclaration d'incidents requises par NIS2 et DORA.


