---
date: 2026-12-17
type: process
pr: "#79"
author: leoippolitos-svg
---

# Capacity planning: from a revenue target to sellers and start dates

## What was done
Added the `capacity-planning` agent skill. It plans backwards from a target: signed deals per month, how many deals must be in each stage and when, ramped sellers per team, and the month a new seller would have to start, as a range. Added the capacity rows it needs to `plan-assumptions`: deals per ramped seller, ramp months, output during ramp, departures and open-deal limits. Registered the skill in the skill map with a trigger test.

## Why
Fourth piece of the `gtm-playbook` project. The forecast skill projects forward, but nothing answered "how many people, and when" from the target.

## Result or decision
- No hire date exists in the data, so the ramp default is one month of onboarding plus the median qualified-to-signed time, rounded up, and labelled as a default.
- Deals per ramped seller default to the median per owner per month from won deals, by team; sales and enterprise are never pooled.
- No departures are assumed, and every plan says so.
- Team totals by default; per-seller numbers only for the roles `agent-security` allows.
- The skill proposes; it never creates a role, a request or a record.

## Rules and context changed
- `context/company/plan-assumptions.md` — five capacity rows.
- `agent/skills/capacity-planning/SKILL.md` — new agent skill.
- `agent/skills/README.md` — a row in the skill map.
- `evals/skills/capacity-planning.yaml` — trigger test.

## Follow-ups
- A `hired_at` field in the owner data would let ramp be measured instead of assumed; it changes ingestion and the generator, so it needs its own data PR.
- Remaining pieces of the project: the qualitative ICP step and RICE in `recommend-automation`.
