# Estimation des coûts : socle de la Landing Zone Cloud

## Estimation mensuelle (eu-west-3 / Paris)

| Service | Configuration | Coût estimé |
|---|---|---:|
| S3 (journaux) | 100 Go de stockage Standard, conservation d'un an | ~2,50 $ |
| CloudTrail | Un trail, toutes les régions ; une première copie des événements de gestion | 0,00 $ |
| GuardDuty | Un compte, hypothèse de référence pour un petit environnement | ~5,00 $ |
| **Total** | | **~7,50 $ / mois** |

La ligne CloudTrail inclut uniquement la première copie des événements de gestion, gratuite selon l'hypothèse retenue. Les événements de données, copies supplémentaires, CloudTrail Insights et CloudTrail Lake ne sont pas inclus et peuvent entraîner des frais additionnels.

## Notes d'optimisation des coûts

- **Règles de cycle de vie S3 :** En production, les journaux de plus de 90 jours peuvent être transférés vers S3 Glacier Instant Retrieval, sous réserve des exigences de conservation, de consultation et de restauration. Vérifier les tarifs de la classe de stockage et les frais liés à la durée minimale de stockage avant d'activer cette transition.
- **GuardDuty :** Le coût varie selon le volume d'événements CloudTrail et de journaux VPC Flow Logs analysés. Cette estimation de référence suppose un environnement de petite taille et ne constitue pas un devis d'utilisation.

## Hypothèses et limites

Il s'agit d'une estimation indicative, et non d'un devis AWS. Les coûts réels dépendent notamment du volume de données, des requêtes, des régions, des options activées, de la rétention, des transferts et des tarifs en vigueur. Vérifier les prix dans AWS Pricing Calculator avant toute décision budgétaire.
