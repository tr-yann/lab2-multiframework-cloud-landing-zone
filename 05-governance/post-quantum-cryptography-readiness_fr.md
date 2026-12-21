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


## Mise à jour ANSSI du 18 décembre 2026 : reprioriser la confiance et les identités

L’avis de l’ANSSI du 18 décembre 2026 renforce l’accélération de la migration post-quantique et ajoute des recommandations transitoires de durcissement des mécanismes asymétriques conventionnels. Lorsque cela est applicable, l’ANSSI recommande des paramètres de courbes elliptiques d’au moins 384 bits et des paramètres RSA d’au moins 3072 bits, en privilégiant les tailles supérieures prises en charge. Ces mesures transitoires concernent la cryptographie conventionnelle : elles ne constituent **pas** de la cryptographie post-quantique et ne remplacent pas la migration vers une PQC standardisée.

Pour ce programme, réviser l’ordre des travaux comme suit :

- Faire remonter les services de confiance dans la feuille de route : autorités de certification, PKI, services d’identité et d’authentification, signatures numériques, signatures de code et de micrologiciels, HSM et racines matérielles de confiance. Planifier tôt la transition des autorités de certification, car les achats, l’interopérabilité et le renouvellement des certificats peuvent prendre du temps.
- Adopter dès que possible l’établissement de clés post-quantique hybride dans les protocoles Internet qui le prennent en charge, après validation de la compatibilité et tests opérationnels. Traiter séparément les signatures post-quantiques dans les certificats : l’ANSSI indique que ce domaine n’est pas encore suffisamment mature pour une migration générale en production. Appliquer ses recommandations transitoires actuelles pour les signatures et suivre l’évolution des normes et des fournisseurs.
- Tenir un inventaire cryptographique priorisé par le risque plutôt que d’attendre un inventaire exhaustif parfait. Prioriser les données sensibles dont la confidentialité ou l’intégrité doit être préservée longtemps, les services exposés sur Internet, les applications métier critiques, l’infrastructure d’identité et les systèmes dont le cycle de vie matériel est long.
- Pour chaque actif critique, consigner les algorithmes et paramètres, les dépendances protocolaires et certificats, la durée de vie des clés/certificats, la durée de conservation des données, le propriétaire, le fournisseur, la voie de mise à niveau, les contraintes opérationnelles et le jalon cible. Ne jamais consigner le matériel secret des clés.
- Mener en parallèle les travaux d’inventaire, de dialogue fournisseurs, d’architecture, de tests, d’achats et de migration. Exiger des preuves techniques des fournisseurs : normes et versions de protocoles prises en charge, feuille de route produit/micrologiciel, résultats d’interopérabilité, informations de validation des implémentations, procédures de mise à niveau et de retour arrière, dates de fin de support.
- Qualifier explicitement les systèmes non évolutifs. Consigner l’absence de mise à niveau, les impacts métier et sûreté, les mesures compensatoires (par exemple restriction des connexions, segmentation, surveillance et contrôle des accès), les options de remplacement, le propriétaire du risque résiduel et la date de réexamen. La segmentation réduit l’accessibilité ; elle ne corrige pas la faiblesse cryptographique.
- Financer le programme par étapes, au moyen de business cases couvrant l’inventaire, l’ingénierie, les infrastructures de certificats et de clés, les capacités HSM, les tests, les coûts fournisseurs, le remplacement des systèmes historiques et la conduite du changement. Rendre compte aux instances exécutives de l’avancement et du risque résiduel, pas uniquement des lacunes d’inventaire.
- Ne pas précipiter une rotation massive non testée des clés, un renouvellement des certificats ou un changement des suites cryptographiques. Tester l’interopérabilité, les performances, la disponibilité, la reprise et le retour arrière dans des environnements représentatifs avant le déploiement en production.

Ce laboratoire est un livrable de planification et de gouvernance, et non une migration déployée. Ses jalons et preuves de contrôle doivent être renseignés pour l’organisation concernée et validés au regard des recommandations ANSSI, NIST et sectorielles en vigueur.

## Sources
- [ANSSI : Courbes elliptiques et transition post-quantique (18 décembre 2026)](https://cyber.gouv.fr/actualites/courbes-elliptiques-et-transition-post-quantique/)
- [ANSSI : FAQ sur la cryptographie post-quantique](https://cyber.gouv.fr/enjeux-technologiques/cryptographie-post-quantique/faq-pqc/)
- [NSA : transition immédiate vers la cryptographie post-quantique (2 décembre 2026)](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/)
- [NISTIR 8547 : Transition to Post-Quantum Cryptography Standards](https://doi.org/10.6028/NIST.IR.8547)


## Repriorisation exécutive : racines de confiance et cycle de vie des certificats

L’article de Dark Reading du 18 décembre 2026 décrit des RSSI qui font remonter les infrastructures de confiance dans leurs plans de migration : autorités de certification, infrastructures à clés publiques, signatures numériques, identités, signatures de code et de micrologiciels. Il rapporte également l’accélération de changements de certificats chez des fournisseurs de navigateurs et de services cloud. Il s’agit de signaux de planification ; vérifier chaque date et exigence propre à un produit directement dans la politique actuelle du fournisseur avant toute modification des certificats en production.

Pour ce laboratoire de landing zone, ajouter un chantier immédiat consacré aux racines de confiance, en parallèle de la protection des données en transit et des données sensibles à longue durée de vie :

- Identifier les autorités de certification publiques et privées, certificats racines et intermédiaires, points de terminaison TLS, identités de charges de travail, authentification interservices, VPN, chaînes de signature de code et de micrologiciels, HSM et services de gestion de clés.
- Construire une cartographie des dépendances de certificats : émetteur, type et taille de clé, algorithme de signature, services dépendants, date de renouvellement/expiration, magasin de confiance, propriétaire, fournisseur, voie de remplacement et impact d’une interruption. Un inventaire des seuls certificats ne recense pas nécessairement tous les usages cryptographiques.
- Confirmer les chaînes de confiance et types de clés concernés par chaque évolution de politique des navigateurs, systèmes d’exploitation, fournisseurs cloud ou partenaires. Distinguer les magasins publics de racines de confiance des magasins privés administrés localement ; leur périmètre diffère.
- Prioriser tôt la transition des autorités de certification et des ancres de confiance, car les certificats et services en aval en dépendent. Planifier le renouvellement, la coexistence temporaire, les tests d’interopérabilité, le retour arrière et la communication client.
- Mener en parallèle les chantiers d’établissement de clés hybride et de renforcement transitoire des signatures conventionnelles. Les paramètres transitoires recommandés par l’ANSSI ne constituent pas de la PQC ; la migration des signatures dans les certificats présente des contraintes distinctes de maturité et de compatibilité.
- Éviter un remplacement massif en urgence fondé uniquement sur des articles de presse. Le rapport de Dark Reading ne divulgue pas l’ensemble des détails techniques ni la gravité des faiblesses rapportées. Suivre les avis ANSSI, NIST et fournisseurs en vigueur, préserver l’agilité cryptographique et fonder les changements sur une exposition produit vérifiée.

L’article constitue un signal stratégique, pas un substitut aux avis techniques. Le NCSC britannique a indiqué séparément que ses recommandations de migration selon le calendrier existant restent inchangées et que les travaux théoriques sur les réseaux euclidiens ne menacent pas, en pratique, les algorithmes standardisés ML-KEM et ML-DSA. Maintenir cette distinction : évaluer séparément l’exposition liée à ECC conventionnelle et aux racines de confiance, d’une part, et la sécurité des algorithmes post-quantiques standardisés, d’autre part.

## Sources complémentaires
- [Dark Reading : How CISOs Are Compressing Post-Quantum Migration Plans (18 décembre 2026)](https://www.darkreading.com/cybersecurity-operations/how-ciso-compressing-post-quantum-migration-plans)
- [NCSC britannique : Statement on recent post-quantum cryptography research (1 décembre 2026)](https://www.ncsc.gov.uk/sites/default/files/2026-12/NCSC-statement-on-recent-post-quantum-cryptography-research_1.pdf)
- [ANSSI : Courbes elliptiques et transition post-quantique (18 décembre 2026)](https://cyber.gouv.fr/actualites/courbes-elliptiques-et-transition-post-quantique/)
