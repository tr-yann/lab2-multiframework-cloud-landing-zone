# Cost Estimate: Cloud Landing Zone Baseline

## Monthly Estimate (eu-west-3 / Paris)

| Service | Configuration | Estimated Cost |
|---|---|---|
| S3 (Logs) | 100 GB standard storage, 1-year retention | ~$2.50 |
| CloudTrail | 1 trail, all regions (management events are free) | ~$2.00 |
| GuardDuty | 1 account, baseline usage | ~$5.00 |
| **Total** | | **~$9.50 / month** |

## Cost Optimization Notes
- **S3 Lifecycle Policies:** In production, logs older than 90 days should be moved to S3 Glacier Instant Retrieval to reduce storage costs by up to 68%.
- **GuardDuty:** Cost scales with the volume of CloudTrail events and VPC Flow Logs processed. The baseline estimate assumes a small environment.

