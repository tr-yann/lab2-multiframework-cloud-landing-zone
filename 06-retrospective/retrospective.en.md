[Lire en Français](retrospective_fr.md) | English Version

# Retrospective: Lab 2

## What Worked Well
- **ADR-Driven Design:** Writing the Architecture Decision Record first made writing the Terraform code much faster. I knew exactly why I was creating each resource and how it mapped to NIS2/DORA.
- **Framework mapping:** Linking selected Terraform resources to control references improves design traceability. It does not demonstrate that the deployed infrastructure satisfies regulatory requirements. Applicability, deployment configuration, test results and control evidence must be reviewed before making an assurance statement.
- **Validation:** Running `terraform validate` caught a nested block syntax error early, preventing deployment failures.

## What I Would Do Differently
- **AWS Organizations:** For true enterprise separation, I would use Terraform to build the actual AWS Organizations structure (OUs and SCPs) rather than just simulating it within a single account for this lab.
- **CI/CD Integration:** I would add a GitHub Actions pipeline to run `terraform plan` on every pull request to enforce peer review.

## Residual Risks
- The DPIA and DORA templates are frameworks, not yet populated with real vendor data.
- The Terraform backend is currently local. In production, it must be migrated to an S3 backend with DynamoDB locking to prevent state corruption.

## Next Steps
- Proceed to **Lab 3: Detection & Response Pipeline** to put in place the SecOps and incident reporting capabilities required by NIS2 and DORA.


