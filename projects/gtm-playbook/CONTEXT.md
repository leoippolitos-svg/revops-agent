# GTM playbook: context

## Summary
The customer journey, the monthly business review, backwards planning, a qualitative ICP and RICE prioritisation are written as context and methods (first pull request). Five pieces remain, in this order: the `monthly-business-review` skill, a journey gold model, the `capacity-planning` skill, the qualitative step in `icp-analysis`, and prioritisation in `recommend-automation`.

## Session history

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
