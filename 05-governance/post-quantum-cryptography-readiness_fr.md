[Read in English](post-quantum-cryptography-readiness_en.md) | Version Française

# Préparation à la Cryptographie Post-Quantique

## Enjeu
Les données à longue durée de vie et les clés de signature de code sont exposées au risque "récolter maintenant, déchiffrer plus tard". BSI C5:2026 prend explicitement en compte le post-quantique et le confidential computing dans ses critères mis à jour. Fournisseurs et clients doivent préparer un inventaire cryptographique et une feuille de route de migration.

## Inventaire
- Points TLS et certificats.
- Passerelles VPN et accès distant.
- PKI, signature de code et de documents.
- Chiffrement des bases et stockages.
- Gestion des clés et dépendances HSM.

## Principes de migration
- Privilégier l'agilité cryptographique : séparer le choix d'algorithme du code applicatif.
- Prévoir des modes hybrides lorsque les fournisseurs les supportent.
- Prioriser la confidentialité longue durée et la signature.
- Suivre les recommandations ANSSI, BSI et NIST et les feuilles de route fournisseurs.

## Correspondance Lab 2
- Inventorier TLS et KMS dans Terraform.
- Documenter les durées de vie des certificats et clés.
- Ajouter des exigences d'agilité cryptographique aux questionnaires fournisseurs.
- Consigner les responsables et dates de migration.


## Mesures transitoires de réduction du risque cryptographique à la suite de l'avis ANSSI de décembre 2026

L'ANSSI réitère la nécessité d'accélérer la transition vers la cryptographie post-quantique. Par précaution pendant cette transition, elle recommande également d'augmenter la taille des paramètres des mécanismes reposant sur les courbes elliptiques et RSA lorsque cette mesure peut être mise en œuvre plus rapidement que la migration post-quantique. Il s'agit d'une mesure temporaire de réduction du risque, et non d'un substitut à la migration post-quantique.

Pour le programme de landing zone :

- Inventorier les usages de RSA et des courbes elliptiques dans TLS, les VPN, la PKI, les signatures, les échanges de clés, les certificats, les HSM et les services cloud managés.
- Identifier les versions de protocoles, les suites algorithmiques, les tailles de clés ou paramètres, les durées de vie des certificats, les dépendances cryptographiques et les durées de conservation des données.
- Prioriser les données confidentielles à longue durée de vie, les ancres de confiance, les systèmes de signature de micrologiciels et de logiciels, ainsi que les systèmes dont le remplacement est long.
- Demander aux fournisseurs leurs feuilles de route de migration post-quantique et hybride, les contraintes d'interopérabilité et les procédures de mise à niveau testées.
- Lorsque l'autorité cryptographique compétente et le support produit le permettent, évaluer une augmentation temporaire de la taille des paramètres RSA et des courbes elliptiques. Consigner les paramètres retenus et leur justification au regard des recommandations ANSSI en vigueur ; ne pas inventer de seuils locaux de taille de clé.
- Définir les jalons, responsables, dépendances, tests, procédures de retour arrière et dates de retrait des algorithmes historiques.
- Réexaminer le plan lorsque l'ANSSI publie des guides techniques actualisés.

Une taille de paramètre RSA ou de courbe elliptique plus élevée ne rend pas le mécanisme sous-jacent résistant à l'informatique quantique. Maintenir des contrôles distincts pour le renforcement transitoire et la migration définitive. Valider la compatibilité, les performances, le support des protocoles et les contraintes de certification avant toute modification en production.
