---
date: 2026-12-18
type: context
pr: "#80"
author: leoippolitos-svg
---

# A qualitative side for the ideal customer profile

## What was done
Added three rules to the `icp` context document: team inputs gathered before each quarterly validation, five success-fit checks per account, and buying-group coverage for mid-market and enterprise deals. Updated the `icp-analysis` agent skill to start from the team lists when they exist, to score competing clusters, and to name what the data cannot see instead of guessing. Added one trigger example.

## Why
Fifth piece of the `gtm-playbook` project. The ICP was measured only from the data; the method (section 1 of the methodologies) asks for team knowledge and post-sale fit as well.

## Result or decision
- Team lists are hypotheses to test, never changes to the profile on their own.
- Success fit and buying-group size are not in gold. The agent names them as open checks for account owners; they cannot change the profile until enough accounts carry them.
- A deal with a single known contact is a qualification risk, not a disqualification.

## Rules and context changed
- `context/rules/icp.md` — team inputs, success fit, buying group. The document stays draft; a change needs Sales and RevOps approval in this pull request.
- `agent/skills/icp-analysis/SKILL.md` — steps 2, 7 and 8 added.
- `evals/skills/icp-analysis.yaml` — one trigger example.

## Follow-ups
- Recording success fit per account needs CRM fields, which is a separate data request.
- A gold table of contacts per company would make buying-group coverage measurable; contacts carry a job title in silver.
- Last piece of the project: RICE in `recommend-automation`.
