# Estimation des coûts : socle de la Landing Zone Cloud

## Estimation mensuelle (eu-west-3 / Paris)

| Service | Configuration | Coût estimé |
|---|---|---:|
| S3 (journaux) | 100 Go de stockage Standard, conservation d'un an | ~2,50 $ |
| CloudTrail | 1 trail, toutes les régions (les événements de gestion sont gratuits) | ~2,00 $ |
| GuardDuty | 1 compte, utilisation de base | ~5,00 $ |
| **Total** | | **~9,50 $ / mois** |

## Notes d'optimisation des coûts

- **Règles de cycle de vie S3 :** En production, les journaux de plus de 90 jours peuvent être transférés vers S3 Glacier Instant Retrieval, sous réserve des exigences de conservation, de consultation et de restauration. Vérifier les tarifs de la classe de stockage et les frais liés à la durée minimale de stockage avant d'activer cette transition.
- **GuardDuty :** Le coût varie selon le volume d'événements CloudTrail et de journaux VPC Flow Logs analysés. Cette estimation de référence suppose un environnement de petite taille.

## Hypothèses et limites

Il s'agit d'une estimation indicative, et non d'un devis AWS. Les coûts réels dépendent notamment du volume de données, des requêtes, des régions, des options activées, de la rétention, des transferts et des tarifs en vigueur. Vérifier les prix dans AWS Pricing Calculator avant toute décision budgétaire.
