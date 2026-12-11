[🇬🇧 Read in English](runbook_en.md) | 🇫🇷 Version Française

# Runbook Opérationnel : Opérations de la Landing Zone

## 1. Déploiement Terraform
Pour déployer l'environnement de base, assurez-vous d'avoir configuré vos identifiants AWS localement (ex: via AWS CLI) avec un accès administrateur.
```bash
cd 03-put in placeation
terraform init
terraform plan -out=plan.out
terraform apply plan.out

