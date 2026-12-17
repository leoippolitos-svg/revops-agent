---
date: 2026-12-17
type: context
pr: "#76"
author: leoippolitos-svg
---

# The customer journey, sourced benchmarks and GTM methods

## What was done
Added the `customer-journey` concept: eight moments from lead to adoption and expansion, each read as volume, conversion and time, mapped to the gold tables that exist and with the missing moments declared. Translated the market words SQL and SAL to Fernway stages in `funnel-stages`. Added three benchmark rows that have a named public source and year. Added methodology sections on a qualitative ICP and on the journey model, the monthly business review, backwards capacity planning and initiative prioritisation. Opened the `gtm-playbook` project to track the next pieces.

## Why
The owner took a GTM engineering course and asked what the repository should take from it. Each idea was checked against public sources first; this pull request keeps only what is sourced and needs no new data.

## Result or decision
- SQL is a deal in qualification; SAL is a deal that reached proposal. The stage definitions stay canonical.
- Adoption and expansion are declared unmeasurable until product usage and expansion MRR exist.
- "10% better in every conversion doubles revenue" is written as 1.1ⁿ (doubling needs about seven steps).
- Benchmarks without a primary source (account executive ramp, headcount split, pipeline coverage) are left out; pipeline coverage is a planning assumption.

## Rules and context changed
- `context/concepts/customer-journey.md` — new concept, draft.
- `context/concepts/funnel-stages.md` — SQL and SAL translation under team differences.
- `context/reports/benchmarks.md` — three sourced rows and the limits of each source.
- `context/index.yaml` — entry for the new concept.
- `docs/standards/revops-methodologies.md` — ICP bullets in section 1, new sections 13 to 16.
- `evals/retrieval_cases.yaml` — four retrieval cases for the new concept.

## Follow-ups
Five pieces listed in `projects/gtm-playbook/CONTEXT.md` and `BACKLOG.md`: the business review skill, the journey gold model, the capacity planning skill, the qualitative ICP step and prioritisation in `recommend-automation`.
