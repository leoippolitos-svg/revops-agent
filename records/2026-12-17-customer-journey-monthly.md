---
date: 2026-12-17
type: data
pr: "#78"
author: leoippolitos-svg
---

# A gold table for the customer journey

## What was done
Added `gold.customer_journey_monthly`: one row per month with the volume of each journey moment (form submissions, MQLs, deals qualified, deals reaching proposal, deals signed, subscriptions live) and the median days of the two long handoffs (qualified to signed, signed to live). Described every column in `schema.yml` with tests on the key and the counts, and pointed the `customer-journey` concept and the `data-map` to it.

## Why
Third piece of the `gtm-playbook` project. The business review and the journey concept needed the whole path in one table, instead of six queries across four models.

## Result or decision
- The table reconciles exactly with the existing models: 474 submissions and 190 MQLs as in `mql_monthly`; 207 qualification, 113 proposal and 39 closed won entries as in `funnel_stage_monthly`; 30 go-lives as in `onboarding_progress`.
- Conversion is deliberately not in the table: monthly volumes are counts by event month, not cohorts, and the cohort rates stay in `funnel_conversion_monthly`.
- Adoption and expansion have no column, because they have no source.
- Handoff times leave out dates out of order and subscriptions without a won deal, as the column descriptions say.

## Rules and context changed
- `pipeline/dbt/models/gold/customer_journey_monthly.sql` and `schema.yml` — new model.
- `context/concepts/customer-journey.md` — the table and its columns.
- `context/crm/data-map.md` — a row in tables and grain.
- `docs/catalog.md` — rebuilt.

## Follow-ups
Remaining pieces of the project: the `capacity-planning` skill, the qualitative ICP step and RICE in `recommend-automation`.
