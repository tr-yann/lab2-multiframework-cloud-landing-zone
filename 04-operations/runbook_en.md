[🇫🇷 Lire en Français](runbook_fr.md) | 🇬🇧 English Version

# Operational Runbook: Landing Zone Operations

## 1. Terraform Deployment
To deploy the baseline environment, ensure you have AWS credentials configured locally (e.g., via AWS CLI) with administrative access.
```bash
cd 03-put in placeation
terraform init
terraform plan -out=plan.out
terraform apply plan.out

