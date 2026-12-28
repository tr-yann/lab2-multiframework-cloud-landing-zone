[Lire en Français](runbook_fr.md) | English Version

# Operational Runbook: Landing Zone Operations

## 1. Purpose and deployment boundary
This runbook describes a controlled deployment exercise for the Lab 2 Terraform baseline. Use an isolated, authorised AWS sandbox unless a separate production change has been approved. The repository is a reference implementation; running these steps does not establish that a live environment has been deployed or is compliant.

## 2. Prerequisites
- Confirm written authorisation, AWS account ID, target region and deployment window.
- Use an organisation-approved AWS IAM Identity Center/SSO profile or short-lived role with only the permissions required by the reviewed Terraform plan. Do not use the root user, shared credentials or broad administrator access as a convenience.
- Require MFA for the human operator. Confirm the active identity and account before running Terraform:
  `aws sts get-caller-identity`
- Use the Terraform version and provider constraints declared by the repository. Review any provider or module changes before execution.
- Protect Terraform state and plan files. They may contain sensitive infrastructure details or secrets. Do not commit them to Git or place them in the evidence folder without sanitisation.

## 3. Validate and plan
From the implementation directory:

```bash
cd 03-implementation
terraform fmt -check -recursive
terraform init
terraform validate
terraform plan -out=plan.out
```

Review the complete plan before applying it. Confirm the account, region, resource scope, IAM permissions, logging, encryption, network exposure, estimated cost and any destructive or replacement actions. Obtain the change approval required by the environment.

## 4. Apply the approved plan
Only after the plan and change have been approved:

```bash
terraform apply plan.out
```

Do not apply a stale plan after the configuration, identity, account or target environment has changed. Generate and review a new plan instead.

## 5. Post-deployment checks
- Confirm the deployed account and region.
- Verify the intended resources and security settings through the relevant AWS APIs or console.
- Check CloudTrail and other configured logging destinations.
- Confirm encryption, access restrictions, network controls and backup settings for the resources in scope.
- Record exceptions, deployment errors and residual risks.
- Retain the commit SHA, Terraform version, plan reference, approval, command output and verification evidence. Redact account identifiers and sensitive infrastructure details before publication.

## 6. State, rollback and teardown
The lab's local Terraform state is for controlled demonstration use only. Protect it with appropriate filesystem access controls and encryption. For any shared or production environment, use an organisation-approved remote backend with access control, encryption, versioning, locking and recovery procedures.

If deployment fails, stop and inspect the plan and state before making further changes. Do not manually delete resources or broaden IAM permissions to force success. Use a reviewed corrective plan or the approved rollback procedure.

Run `terraform destroy` only in the isolated lab account after confirming that every resource in the destroy plan belongs to this exercise and that no shared or business-critical service will be affected.

## 7. Operational review
Review configuration drift, access, logs, backup and recovery evidence, cost and approved exceptions at the cadence defined by the service owner. A successful Terraform validation or deployment is not proof of regulatory compliance, production readiness or effective operation.
