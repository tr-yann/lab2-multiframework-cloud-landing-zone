# Cost Estimate: Cloud Landing Zone Baseline

## Monthly Estimate (eu-west-3 / Paris)

| Service | Configuration | Estimated Cost |
|---|---|---|
| S3 (Logs) | 100 GB standard storage, 1-year retention | ~$2.50 |
| CloudTrail | 1 trail, all regions (management events are free) | ~$2.00 |
| GuardDuty | 1 account, baseline usage | ~$5.00 |
| **Total** | | **~$9.50 / month** |

## Cost Optimization Notes
- **S3 Lifecycle Policies:** In production, logs older than 90 days may be transitioned to S3 Glacier Instant Retrieval, subject to retention, access and restoration requirements. Confirm the applicable storage-class pricing and minimum-duration charges before enabling the transition.
- **GuardDuty:** Cost scales with the volume of CloudTrail events and VPC Flow Logs processed. The baseline estimate assumes a small environment.

## Assumptions and limitations

This is an indicative estimate, not an AWS quotation. Actual costs depend on data volume, requests, regions, enabled features, retention, data transfer and current pricing. Verify the estimate in AWS Pricing Calculator before making a budget decision.

