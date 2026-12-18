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


## Mise à jour ANSSI de décembre 2026 et transition des courbes elliptiques

Dans son avis du 4 décembre 2026, l'ANSSI rappelle que les résultats théoriques récents en cryptanalyse ne constituent pas une compromission pratique immédiate de la cryptographie déployée. Elle appelle néanmoins à accélérer la migration post-quantique, à recourir à l'hybridation, à développer l'agilité cryptographique et à choisir les jeux de paramètres offrant le niveau de sécurité approprié le plus élevé. L'objectif annoncé par l'ANSSI est de migrer les systèmes sensibles vers la cryptographie post-quantique d'ici fin 2030 et d'éviter, après cette date, le déploiement de produits dépourvus de PQC.

La cryptographie conventionnelle à courbes elliptiques (ECC), notamment les mécanismes classiques d'établissement de clés et de signature, n'est pas une cryptographie post-quantique. Augmenter la taille d'une clé ECC ou les paramètres d'une courbe ne la rend pas résistante à l'informatique quantique. L'ECC peut rester le composant classique d'un mécanisme hybride pendant la transition, mais ne doit pas être présentée comme son composant post-quantique.

Pour le programme de landing zone :

- Inventorier en priorité les usages des courbes elliptiques, notamment ECDH/ECDHE, ECDSA, X25519, Ed25519, TLS, VPN, PKI, certificats, signatures de code et de micrologiciels, HSM et services cloud managés.
- Consigner les algorithmes, versions de protocoles, jeux de paramètres, durées de vie des certificats et clés, dépendances, durées de conservation des données, responsables des systèmes et dépendances fournisseurs.
- Identifier les données confidentielles à longue durée de vie, les ancres de confiance, les systèmes de signature de micrologiciels et de logiciels, ainsi que les systèmes dont le remplacement est long.
- Prioriser la migration des usages sensibles vers des mécanismes post-quantiques standardisés, en recourant à l'établissement de clés hybride et/ou à des signatures hybrides lorsque cela est pris en charge et approprié.
- Conserver le mécanisme ECC conventionnel uniquement comme composant classique d'une construction hybride correctement conçue ; ne pas présenter des paramètres ECC plus élevés comme de la PQC.
- Sélectionner les jeux de paramètres offrant le niveau de sécurité approprié le plus élevé pour les mécanismes standardisés retenus, conformément aux recommandations ANSSI en vigueur et au support des produits. Ne pas inventer de seuils locaux de taille de clé ni modifier les paramètres des algorithmes standardisés.
- Exiger des fournisseurs des feuilles de route, des preuves d'interopérabilité, des éléments d'assurance sur les implémentations, des procédures de mise à niveau et de l'agilité cryptographique.
- Définir les jalons, responsables, dépendances, tests, procédures de retour arrière et dates de retrait des mécanismes historiques. Intégrer les échéances de qualification et d'achat pertinentes pour l'organisation.
- Réexaminer le plan lorsque l'ANSSI actualise ses recommandations techniques.

Avant toute modification en production, valider la compatibilité, les performances, le support des protocoles, la sécurité des implémentations et les contraintes de certification. Considérer l'objectif de 2030 comme une échéance de planification de la transition, et non comme la preuve que chaque produit ou usage peut être migré sans travaux d'ingénierie.
