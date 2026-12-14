[🇬🇧 Read in English](post-quantum-cryptography-readiness_en.md) | 🇫🇷 Version Française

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
