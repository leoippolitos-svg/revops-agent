---
name: monthly-business-review
description: "Prepares the pack of the monthly business review: last month's actions, the customer journey against the plan assumptions, one dominant bottleneck, recovery scenarios and at most three owned actions. Use when someone asks for the monthly business review, the MBR, the month's review against plan, or to prepare the monthly revenue meeting."
---

# Monthly business review

Method: section 14 of `docs/standards/revops-methodologies.md`. Ritual and template: the `monthly-business-review` context document. Baseline: `plan-assumptions` and `okrs`.

## Steps

1. **Fix the month.** The review is about the last closed month; never review a month in progress. State the data date.
2. **Read last month's actions** from the previous pack in `analyses/<YYYY-MM>-business-review/`. If there is none, say this is the first review and skip the block.
3. **Calibrate.** Reproduce ending MRR and active customers of the month before anything else. A number that does not reproduce stops the pack (`data-discrepancy`).
4. **Load the baseline.** For each row of `plan-assumptions`, use the approved value, or compute the default it names and label it "default assumption, not approved".
5. **Journey against the plan.** For each moment of `customer-journey`: volume, conversion (mature cohorts only, numerator and denominator) and time, next to the assumption and the same month a year earlier. Use `funnel-diagnosis` for the funnel stages.
6. **Find the dominant bottleneck**: the moment whose gap to the assumption costs the most of the target. Only then open its breakdown by team, channel or segment, with n. Check that a gap is real with `statistical-check` before calling it.
7. **Read it** with the typical readings of the method (volume against conversion, time above the assumption, dependence on a few people, mix shift).
8. **Recovery scenarios.** From today to the target in `okrs`: a low, middle and high case, built with `forecast-revenue` and the assumptions.
9. **Propose at most three actions**, each with a suggested owner team, a date and the metric that will show it worked. The agent proposes; the meeting decides. Never write an action into a system.
10. **Write the pack** in the template order and hand it to `new-analysis` to ship as an analysis pull request.

## Rules

- Compare with the assumption first, then with last year; last month alone is not a baseline.
- One dominant bottleneck and three messages. Fifteen breakdowns and fifteen actions are a failure of the pack.
- Every rate shows `x% (n/N)`. A moment with no source (adoption, expansion) is shown as missing, never estimated.
- Never end with description only: every finding leads to an action or to "no action, because".

## Example

"Prepare the November MBR." Pack: two of three October actions done, one late; messages: MQLs on plan, discovery to proposal 31% (11/35) against a default assumption of 45%, ending MRR at 62% of the target; method note: assumptions are defaults, last two cohorts immature; bottleneck: discovery to proposal in mid-market; scenarios: the target needs proposal conversion back near 45% from January; actions: a proposal review step for mid-market (Sales, by January 15, discovery to proposal rate).

## Troubleshooting

- **No approved assumptions**: run on defaults and put "assumptions not approved" in the method note and in the first message.
- **Too few deals in a cohort** (under 20 qualified): say the gap cannot be called and keep it out of the bottleneck.
- **The anchor does not reproduce**: stop and fix the method before building the pack.
