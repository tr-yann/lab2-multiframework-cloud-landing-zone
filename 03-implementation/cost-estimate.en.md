# Cost Estimate: Cloud Landing Zone Baseline

## Monthly Estimate (eu-west-3 / Paris)

| Service | Configuration | Estimated Cost |
|---|---|---:|
| S3 (Logs) | 100 GB Standard storage, 1-year retention | ~$2.50 |
| CloudTrail | One trail, all regions; one copy of management events | $0.00 |
| GuardDuty | One account, small-environment baseline assumption | ~$5.00 |
| **Total** | | **~$7.50 / month** |

The CloudTrail line includes only the first copy of management events, which is free under the stated assumption. Data events, additional copies, CloudTrail Insights and CloudTrail Lake are not included and may add charges.

## Cost Optimization Notes
- **S3 Lifecycle Policies:** In production, logs older than 90 days may be transitioned to S3 Glacier Instant Retrieval, subject to retention, access and restoration requirements. Confirm the applicable storage-class pricing and minimum-duration charges before enabling the transition.
- **GuardDuty:** Cost scales with the volume of CloudTrail events and VPC Flow Logs processed. The baseline estimate assumes a small environment and is not a usage quote.

## Assumptions and limitations

This is an indicative estimate, not an AWS quotation. Actual costs depend on data volume, requests, regions, enabled features, retention, data transfer and current pricing. Verify the estimate in AWS Pricing Calculator before making a budget decision.
