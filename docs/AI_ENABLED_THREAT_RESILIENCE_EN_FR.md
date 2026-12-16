# AI-Enabled Threats and Cloud Resilience | EN / FR

## English
Extend cloud landing-zone assurance to automated discovery and identity/control-plane abuse. Review public endpoints, DNS, exposed storage, overly permissive IAM, workload identities, secrets, CI/CD federation, logging gaps and backup administration.

### Verification checklist
- Enforce least privilege and MFA for human administrators; use short-lived workload credentials.
- Require account/organisation boundaries on cross-account roles and restrict trust policies.
- Test storage public-access blocks, encryption, versioning, logging and recovery configuration.
- Alert on privilege changes, unusual API enumeration, key creation, logging disablement and backup deletion.
- Run policy-as-code and Terraform security checks in CI; retain plan output and review evidence.
- Define cloud-service RTO/RPO and test restore in an isolated account.

AI-assisted scanning increases the importance of exposure inventory and remediation speed. Static validation is not evidence of a successful live deployment; record cloud account, region, test date and permissions for any live acceptance test.

## Français
Étendre l'assurance de la landing zone aux découvertes automatisées et aux abus des identités et du plan de contrôle. Examiner les points d'entrée publics, DNS, stockages exposés, permissions IAM excessives, identités de workloads, secrets, fédération CI/CD, lacunes de journalisation et administration des sauvegardes.

Vérifier le moindre privilège, les rôles inter-comptes, les protections des stockages, le chiffrement, la journalisation, les alertes sur les changements de privilèges et la suppression des sauvegardes. Intégrer les contrôles Terraform et policy-as-code à la CI, conserver les plans et preuves de revue, définir les RTO/RPO et tester une restauration isolée.

Une validation statique ne prouve pas un déploiement réel. Pour tout test en environnement cloud, consigner le compte, la région, la date et les permissions utilisées.

## Cloud acceptance evidence | EN / FR

### English
For each control, retain the Terraform plan, policy-test result, reviewed change, account/region context and evidence timestamp. A live acceptance record must identify the test identity and permissions, observed cloud state, log evidence and rollback result. Test restore in an isolated account; a successful plan or static validation does not prove recoverability.

### Français
Pour chaque contrôle, conserver le plan Terraform, le résultat des tests de politiques, la modification revue, le contexte compte/région et l'horodatage. Une recette en environnement réel doit préciser l'identité de test, ses permissions, l'état cloud observé, les journaux et le résultat du retour arrière. Tester la restauration dans un compte isolé ; un plan réussi ou une validation statique ne prouve pas la capacité de reprise.
