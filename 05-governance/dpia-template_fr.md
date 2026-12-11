[🇬🇧 Read in English](dpia-template_en.md) | 🇫🇷 Version Française

# Modèle d'Analyse d'Impact relative à la Protection des Données (AIPD)

## 1. Description du Traitement
- **Finalité** : [ex: Onboarding des clients pour les services d'investissement]
- **Catégories de données** : [Identité, données financières, profil d'investissement]
- **Personnes concernées** : [Clients, prospects]
- **Destinataires** : [Fournisseur cloud (AWS), fournisseur KYC]
- **Conservation** : [Durée selon l'Art.5(1)(e) du RGPD et l'Art.10 de DORA]

## 2. Nécessité et Proportionnalité
- **Base légale** : [Contrat, obligation légale]
- **Minimisation des données** : [Champs collectés, justification]

## 3. Risques pour les Droits et Libertés
| Risque | Probabilité | Impact | Mesures d'atténuation |
|---|---|---|---|
| Accès non autorisé | Moyenne | Élevé | Chiffrement (A.8.24), MFA (A.8.5) |
| Perte de données | Faible | Élevé | Sauvegarde, redondance |
| Conservation excessive | Moyenne | Moyen | Politique de cycle de vie |

## 4. Mesures Envisagées
- **Techniques** : Chiffrement, contrôle d'accès, journalisation.
- **Organisationnelles** : Revue annuelle de l'AIPD, validation par le DPO.
- **Mapping des frameworks** : RGPD Art.32, ISO 27001 A.8.24, NIS2 Art.21(2)(h).

