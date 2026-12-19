# GTM playbook: context

## Summary
The customer journey, the monthly business review, backwards planning, a qualitative ICP and RICE prioritisation are written as context and methods (#76). Built since: the `monthly-business-review` skill (#77), the `customer_journey_monthly` gold table (#78), the `capacity-planning` skill (#79) and the qualitative ICP step (#80). Assumption values wait for the owner. One piece remains: prioritisation in `recommend-automation`.

## Session history

- **Digest, date:** 2026-12-18
- **Context:** fifth piece of the project, after #79 merged.
- **What was done:** added team inputs, success fit and buying group to `icp`, and the matching steps to `icp-analysis`.
- **Result:** the skill now separates what the data shows from what only the teams and the account owners know.
- **Decision:** success fit and buying group are named as open checks, never estimated.
- **Open items:** CRM fields for success fit; a gold table of contacts per company; RICE in `recommend-automation`.
- **Where the detail is:** `records/2026-12-18-icp-qualitative.md`.
- **Catalog:** rebuilt; no model changed.

- **Digest, date:** 2026-12-17 (fourth session)
- **Context:** fourth piece of the project, after #78 merged.
- **What was done:** wrote the `capacity-planning` agent skill, five capacity rows in `plan-assumptions`, a skill-map row and a trigger test.
- **Result:** the skill can build a backwards plan from gold today, with ramp and deals per seller as labelled defaults.
- **Decision:** ramp is assumed (no hire date in the data); no departures assumed; team totals by default, per-seller figures only for the roles `agent-security` allows.
- **Open items:** `hired_at` in the owner data (its own data PR); the two pieces in the summary; owner approval of the assumptions.
- **Where the detail is:** `records/2026-12-17-capacity-planning.md`.
- **Catalog:** rebuilt; no model changed.

- **Digest, date:** 2026-12-17 (third session)
- **Context:** third piece of the project, after #77 merged.
- **What was done:** built `gold.customer_journey_monthly` with tests and catalog entries, and linked it from `customer-journey` and `data-map`.
- **Result:** the table reconciles exactly with `mql_monthly`, `funnel_stage_monthly` and `onboarding_progress`.
- **Decision:** no conversion columns (counts by event month are not cohorts); no adoption or expansion columns (no source).
- **Open items:** the three pieces in the summary; owner approval of the plan assumptions.
- **Where the detail is:** `records/2026-12-17-customer-journey-monthly.md`.
- **Catalog:** rebuilt with the new model.

- **Digest, date:** 2026-12-17 (second session)
- **Context:** second piece of the project, after #76 merged.
- **What was done:** wrote the `monthly-business-review` agent skill, the `plan-assumptions` rule document and the `monthly-business-review` process document, a skill-map row and a trigger test.
- **Result:** the skill can build a full pack from gold today. Assumption values are not approved, so it runs on defaults computed from mature cohorts and says so.
- **Decision:** no router intent was added; the skill is picked from the skill map, like `business-health-diagnosis`. Retrieval eval cases cover concepts only, so the two new documents have none.
- **Open items:** owner approval of the assumption values; the four remaining pieces in the summary.
- **Where the detail is:** `records/2026-12-17-monthly-business-review.md`.
- **Catalog:** rebuilt for the two new documents; no model changed.

- **Digest, date:** 2026-12-17
- **Context:** the owner took a GTM engineering course (classes from November to December 2026: business review, GTM principles, product mindset, roadmap, data model, ICP and team structure) and asked what the repository should take from it.
- **What was done:** compared the classes with the repository, checked each claim against public sources, and wrote the parts that need no new data: the `customer-journey` concept, the SQL and SAL translation in `funnel-stages`, three sourced benchmark rows, and methodology sections on ICP (section 1) and 13 to 16.
- **Result:** what the repository can already measure along the journey: lead, MQL, the deal stages, signed and go-live. What it cannot measure: adoption (no product usage), expansion (MRR has only new and churn), loss reasons, and seller hire dates or quotas (needed for capacity from data).
- **Decision:** claims corrected or dropped after checking sources:
  - "10% better in every conversion doubles revenue" holds only with about seven steps (1.1ⁿ); written with the correct numbers.
  - Buying group size is 6 to 10 people (Gartner's public figure), not 6 to 15.
  - A "Google study" on outcome roadmaps was not found and is not cited.
  - The headcount split by function per revenue band was not found in public sources and is not used.
  - Account executive ramp time is left out of benchmarks until the primary Bridge Group report is read.
- **Open items:**
  1. `monthly-business-review` agent skill, with a stage-assumptions document next to `okrs`, a routing row and trigger evals.
  2. Gold `customer_journey_monthly`: volume, conversion and time from lead to go-live.
  3. `capacity-planning` agent skill: backwards plan from the target with ramp as an assumption; later, `hired_at` in the owner generator.
  4. A qualitative step in `icp-analysis` and `icp.md`: team inputs, success fit, buying group.
  5. RICE and committed / discovery / bet in `recommend-automation`.
  - Left out on purpose: organisation design, hiring process, product analytics tools (no product data, and a new dependency needs an ADR).
- **Where the detail is:** sources read: the Winning by Design bowtie standard, The Bridge Group SDR report 2025, Gartner's B2B buying journey page, Intercom's RICE article (2018), Pendo's Feature Adoption Report (2019), ICONIQ growth and efficiency reports, and vendor guides on pipeline coverage.
- **Catalog:** no change; no model or column was added.
