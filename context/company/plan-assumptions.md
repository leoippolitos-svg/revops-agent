---
id: plan-assumptions
title: Plan assumptions per journey moment
kind: rule
owner_team: RevOps
status: draft
last_reviewed: 2026-12-17
related: [okrs, customer-journey, funnel-stages, mrr]
---

# Plan assumptions per journey moment

## Purpose

The baseline that the monthly business review compares against: for each moment of [[concept:customer-journey]], the volume, conversion and time the plan expects. The agent reads it when it prepares a business review, or when a question asks "are we where the plan expected?". Targets are not here, they are in [[doc:okrs]]; current values are never here, they are queried. RevOps owns it with Sales; leadership approves the values once a year.

## Rules

- **Status draft: no value is approved yet.** Until the owner writes a value in the table, the agent uses the default in the last column and labels it "default assumption, not approved" in every output.
- Defaults are computed at review time from history, never typed in: the median of the mature cohorts (see [[concept:funnel-stages]]) of the twelve months before the review month. Immature cohorts never enter a default.
- An approved value replaces its default and keeps its date and approver in the table. Values are recalibrated about once a year, after the first half, not every quarter: a quarter is too short for a cohort to close.

| Moment | Assumption | Approved value | Default when not approved |
|---|---|---|---|
| MQL | MQLs per month | not set | the OKR target in [[doc:okrs]] on [[gold.mql_monthly.marketing_mqls]] |
| Qualified deal | Share of MQLs that become a deal in 30 days | not set | median of [[gold.mql_to_deal_monthly.mqls_with_deal_30d]] over [[gold.mql_to_deal_monthly.marketing_mqls]] |
| Discovery | Qualified to discovery | not set | median of [[gold.funnel_conversion_monthly.reached_discovery]] over [[gold.funnel_conversion_monthly.deals_qualified]] |
| Proposal | Discovery to proposal | not set | median of [[gold.funnel_conversion_monthly.reached_proposal]] over [[gold.funnel_conversion_monthly.reached_discovery]] |
| Signed | Win rate | not set | the OKR target in [[doc:okrs]], else the median of mature cohorts from [[gold.funnel_conversion_monthly.closed_won]] and [[gold.funnel_conversion_monthly.closed_lost]] |
| All open stages | Days in each stage | not set | median of [[gold.funnel_time_in_stage_monthly.median_days_in_stage]] per stage |
| Signed | Average yearly deal value | not set | median of [[gold.deal_amount.amount_usd]] for closed won deals |
| Live | Days from kickoff to go-live | not set | median of the days from [[gold.onboarding_progress.kickoff_at]] to [[gold.onboarding_progress.go_live_at]] |
| Pipeline | Coverage: open pipeline over the value still needed this quarter | not set | 3, a common planning convention, not a benchmark |
| Retention | Churned MRR over starting MRR | not set | the OKR target in [[doc:okrs]] |
| Capacity | Deals one ramped seller signs per month, per team | not set | median per month of closed won deals per owner in [[gold.deal_subscription_reconciliation.owner_id]] and [[gold.deal_subscription_reconciliation.closed_at]], over the last twelve months, by [[gold.owner_directory.team]] |
| Capacity | Months for a new seller to ramp | not set | one month of onboarding plus [[gold.customer_journey_monthly.median_days_qualified_to_signed]], rounded up to whole months; there is no hire date in the data to measure it |
| Capacity | Output during ramp | not set | linear: a seller in month k of an r-month ramp signs k/r of a ramped seller |
| Capacity | Sellers who leave per year | not set | none assumed; say so in every plan |
| Capacity | Open deals one seller can carry | the limits in [[concept:lead-routing]] | the same |

- The backwards plan (section 15 of `docs/standards/revops-methodologies.md`) uses these values to say how many deals must be in each stage in each month to reach the target, and the capacity rows to say how many ramped sellers that takes, see the `capacity-planning` agent skill.

## Owner and approvers

RevOps owns the table. Sales approves the funnel rows, Onboarding the go-live row, Customer Success the retention row, and leadership signs off the full set once a year in a pull request.
