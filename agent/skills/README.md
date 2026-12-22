# Business skills

Skills the RevOps agent loads to do business work. A skill named in an intent's row of `agent/directives/routing.md` loads automatically; the others are picked by the analyst (or the coding agent running the `new-analysis` skill) from the map below.

| Question looks like | Skill | Tier | Extra documents |
|---|---|---|---|
| why did conversion drop, where does the funnel leak | `funnel-diagnosis` | standard | `funnel-stages`, `crm-map` |
| how has a metric moved | `trend-analysis` | standard | the metric's document |
| why don't two numbers match | `data-discrepancy` | standard | `cross-cutting-rules` |
| build a report | `html-report` | standard | `okrs` |
| how did a cohort perform | `cohort-analysis` | standard | `funnel-stages` |
| which accounts are at risk | `detect-risk` | standard | `area-customer-success` |
| where will MRR land | `forecast-revenue` | standard | `mrr`, `okrs` |
| which deals to focus on | `score-deals` | fast | `metrics-sales` |
| a question across two sources | `cross-source-analysis` | standard | `cross-cutting-rules` |
| which accounts to contact first, who shows buying signals | `account-priority` | standard | `buying-signals`, `icp` |
| is a change real or noise | `statistical-check` | fast | the metric's document |
| change, approve or decide something | `escalate-to-human`, `writeback-request` | fast | `writeback-rules` |
| this keeps coming back every week | `recommend-automation` | fast | `apps`, the run catalog |
| who is our ideal customer | `icp-analysis` | standard | `icp`, `company` |
| how is the business really doing | `business-health-diagnosis` | standard | `okrs`, `metrics-*` |
| did an automation deliver | `automation-impact` | standard | the automation's spec |
| prepare the monthly business review | `monthly-business-review` | standard | `monthly-business-review`, `plan-assumptions`, `customer-journey`, `okrs` |
| how many sellers or deals the target needs | `capacity-planning` | standard | `plan-assumptions`, `okrs`, `lead-routing` |

The methods behind these skills are in [docs/standards/revops-methodologies.md](../../docs/standards/revops-methodologies.md).
