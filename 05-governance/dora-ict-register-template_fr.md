[Read in English](dora-ict-register-template_en.md) | Version Française

# Registre d'informations DORA — Accords avec des prestataires tiers TIC

Cette structure constitue un exemple de registre d'informations pour l'entité financière. Il doit couvrir les accords contractuels relatifs à l'utilisation de services TIC conformément à DORA et aux normes techniques applicables. Ne limitez pas le registre aux fournisseurs qui soutiennent des fonctions critiques ou importantes.

| Champ | Description | Exemple |
|---|---|---|
| Entité financière | Entité juridique qui utilise le service TIC | Example Bank S.A. |
| Prestataire tiers TIC | Entité juridique contractante | AWS EMEA SARL |
| Identifiant du prestataire | LEI ou autre identifiant applicable | À vérifier |
| Référence du contrat | Identifiant interne du contrat | AWS-2026-001 |
| Service TIC | Description et type de service | Hébergement d'infrastructure cloud |
| Bénéficiaire / fonction métier | Fonction ou ligne métier utilisant le service | Plateforme de banque numérique |
| Fonction critique ou importante | Indiquer si le service soutient une fonction critique ou importante et justifier | Oui — traitement des paiements clients |
| Localisations du service | Lieux de stockage et de traitement des données, y compris les accès de support pertinents | eu-west-3 ; lieux de support à confirmer |
| Chaîne de sous-traitance | Sous-traitants TIC pertinents et chaîne de service | Prestataire et sous-traitants importants |
| Catégories de données | Données personnelles, financières, confidentielles et autres | Données personnelles et transactions clients |
| Dates contractuelles | Début, renouvellement, résiliation et préavis | À compléter |
| Droits d'audit et d'accès | Droits contractuels d'audit, d'inspection, d'accès et de coopération | Clauses de l'article 30 de DORA à évaluer |
| Sécurité et incidents | Exigences de sécurité, assistance en cas d'incident et délais de notification | Référence de l'annexe contractuelle |
| Sortie et résiliation | Stratégie de sortie, assistance à la transition, restitution/suppression des données et portabilité | Plan de migration et de sortie testé |
| Concentration et substituabilité | Dépendance, risque de concentration et alternatives disponibles | Architecture multi-région ; alternatives évaluées |
| Dernière revue | Date, responsable et référence de preuve | 10/12/2026 ; responsable à désigner |

## Notes de gouvernance
- L'article 28 de DORA impose aux entités financières de tenir et de mettre à jour un registre d'informations couvrant les accords contractuels relatifs à l'utilisation de services TIC.
- Les articles 28 à 30 de DORA traitent du risque lié aux prestataires tiers, de l'évaluation, des accords contractuels, des droits d'accès et d'audit, de la sous-traitance et des exigences de sortie. Associez chaque exigence au contrat et aux preuves pertinentes ; ne citez pas l'article 30 comme une clause générique de droit d'audit sans vérifier la disposition exacte.
- Identifiez les services qui soutiennent des fonctions critiques ou importantes et appliquez les exigences d'évaluation, contractuelles et de sortie correspondantes.
- Évaluez le risque de concentration, la substituabilité, les chaînes de sous-traitance, les lieux de traitement et la capacité à maintenir les services en cas de défaillance du fournisseur ou de sortie.
- Le registre constitue une preuve de gouvernance documentaire, et non la preuve de conformité du fournisseur ou de l'accord. Validez les entrées au regard des contrats signés, des annexes de service et des normes techniques en vigueur.
