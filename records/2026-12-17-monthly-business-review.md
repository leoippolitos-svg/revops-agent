---
date: 2026-12-17
type: process
pr: "#77"
author: leoippolitos-svg
---

# The monthly business review: ritual, plan assumptions and agent skill

## What was done
Added the `monthly-business-review` agent skill, which prepares the review pack: last month's actions, the customer journey against the plan, one dominant bottleneck, recovery scenarios and at most three owned actions. Added two context documents it needs: `plan-assumptions` (the baseline per journey moment) and `monthly-business-review` (when the review runs, who presents, the pack template). Registered the skill in the agent's skill map with a trigger test.

## Why
Second piece of the `gtm-playbook` project. The review method (section 14 of the methodologies) needs a baseline per stage to compare against, and the repository had only end targets in `okrs`.

## Result or decision
- No assumption value is approved yet. Until the owner approves one, the agent computes a default from the median of the mature cohorts of the last twelve months and labels it "default assumption, not approved".
- Pipeline coverage defaults to 3 as a planning convention, not a benchmark.
- The skill proposes actions; the meeting decides them, and the agent never writes an action into a system.
- The skill is picked from the skill map, not routed automatically: adding a router intent was left out to keep the change small.

## Rules and context changed
- `context/company/plan-assumptions.md` — new rule document, draft.
- `context/rules/monthly-business-review.md` — new process document, draft.
- `context/index.yaml` — two entries.
- `agent/skills/monthly-business-review/SKILL.md` — new agent skill.
- `agent/skills/README.md` — a row in the skill map.
- `evals/skills/monthly-business-review.yaml` — trigger test.

## Follow-ups
- The owner approves the assumption values (Sales, Onboarding, Customer Success, leadership).
- Run the trigger and answer evals once a real key exists (BACKLOG).
- Next pieces of the project: the journey gold model, `capacity-planning`, the qualitative ICP step, RICE in `recommend-automation`.
