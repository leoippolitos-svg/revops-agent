---
id: customer-journey
title: Customer journey
owner_team: RevOps
status: draft
last_reviewed: 2026-12-17
related: [mql, funnel-stages, closed-won-provisioning, active-customer, mrr]
---

# Customer journey

## Definition

The customer journey is the whole path of one company, from the first form it fills in to the moment it gets the most value from Fernway and grows its contract. It joins the pre-sale funnel and the post-sale life of the account into one sequence of moments, each with a volume, a conversion to the next moment and a time between them. It follows the bowtie shape described publicly by Winning by Design: acquisition on the left, the signature in the middle, retention and expansion on the right.

## Rules

- The journey has eight moments. Each moment is defined by its own document, never redefined here:
  1. **Lead**: a form submission, [[gold.mql_monthly.form_submissions]].
  2. **MQL**: Marketing's flag, [[gold.mql_monthly.marketing_mqls]], see [[concept:mql]].
  3. **Qualified deal**: a deal opened in qualification, [[gold.funnel_conversion_monthly.deals_qualified]], see [[concept:funnel-stages]].
  4. **Discovery**: the deal reached discovery, [[gold.funnel_conversion_monthly.reached_discovery]].
  5. **Proposal**: the deal reached proposal, [[gold.funnel_conversion_monthly.reached_proposal]]. This is the sales accepted opportunity.
  6. **Signed**: closed won, [[gold.funnel_conversion_monthly.closed_won]], see [[concept:closed-won-provisioning]].
  7. **Live**: the onboarding milestone go-live, [[gold.onboarding_progress.go_live_at]].
  8. **Adoption and expansion**: recurring use and a growing contract. Not measurable yet, see Gotchas.
- The monthly volume of every moment, from form submission to go-live, is in one table, [[gold.customer_journey_monthly]]: [[gold.customer_journey_monthly.form_submissions]], [[gold.customer_journey_monthly.marketing_mqls]], [[gold.customer_journey_monthly.deals_qualified]], [[gold.customer_journey_monthly.deals_reached_proposal]], [[gold.customer_journey_monthly.deals_signed]] and [[gold.customer_journey_monthly.subscriptions_live]]. Its handoff times are [[gold.customer_journey_monthly.median_days_qualified_to_signed]] and [[gold.customer_journey_monthly.median_days_signed_to_live]]. Its volumes are counts by the month of the event, not cohorts, so they are never divided by each other.
- Every moment is read with three numbers: **volume** (how many reached it in the period), **conversion** (the share that reached the next moment, by cohort) and **time** (the days between the two moments). A report that shows only volume is incomplete.
- Conversion between two moments is a cohort rate, as in [[concept:funnel-stages]]: the companies or deals that entered the first moment in one month, divided into those that ever reached the next one. Never divide this month's count of one moment by this month's count of another.
- Time from signed to live is the days between the deal closing and [[gold.onboarding_progress.go_live_at]], by month of go-live in [[gold.customer_journey_monthly.median_days_signed_to_live]]. Inside onboarding, the clock starts at [[gold.onboarding_progress.kickoff_at]], see [[doc:area-onboarding]].
- Cross-team rates join several moments and belong to more than one team: **pipeline generation** (lead to qualified deal: Marketing, SDR and Sales together) and **effective onboarding** (signed to live: Sales, Onboarding and Customer Success together).
- How much of the journey to report depends on the maturity of the data, not on ambition. Start with three moments (MQL, qualified deal, signed), add live, and only then the moments in between. A moment with no reliable source is shown as missing, never estimated.
- Small gains multiply along the journey. If every one of n conversions rises by 10%, the output rises by 1.1 to the power n: about 46% over four conversions, 61% over five, and it only doubles after about seven. Say which conversions were improved when quoting the gain.

## Gotchas

- Adoption has no source yet: product usage data does not exist ([[doc:metrics-product]] is draft). The health band [[gold.account_health.latest_band]] is a proxy and must be labelled as one.
- Expansion has no source yet: [[gold.mrr_monthly]] records new and churned MRR only ([[gold.mrr_monthly.new_mrr_usd]], [[gold.mrr_monthly.churned_mrr_usd]]), with no expansion or downsell movement. An answer about expansion says the data is missing.
- The unit changes along the journey: leads are submissions, the middle is deals, the right side is subscriptions and companies. A conversion across a change of unit needs the join written down, see [[concept:cross-cutting-rules]].
- A company can go through the journey more than once (a new deal after churn). Each pass is its own path.
- Signed is not live and live is not active. A customer counts as active from the first paid month, see [[concept:active-customer]].

## Team differences

- Many teams and courses say **SQL** and **SAL**. At Fernway, an SQL is the qualified deal (moment 3), and a SAL (sales accepted opportunity) is a deal that reached proposal (moment 5). **The moments in this document are canonical**; the market words are translated, never added as new stages.
- Sales says "won" at the signature. The journey calls it **signed**, because the work of the right side of the bowtie starts there, see [[concept:closed-won-provisioning]].

## Examples

In March, 200 forms come in and Marketing flags 60 as MQL. The March cohort of qualified deals has 30 deals: 18 reach discovery, 10 reach proposal and 4 are signed so far. Of the 4 signed, 3 reach go-live, after a median of 40 days. The report shows each moment with its count, each conversion with its numerator and denominator (18/30, 10/18, 4/10, 3/4), and says that adoption and expansion are not measured yet.
