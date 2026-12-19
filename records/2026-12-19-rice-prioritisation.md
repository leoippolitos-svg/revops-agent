---
date: 2026-12-19
type: process
pr: "#81"
author: leoippolitos-svg
---

# Ordering automation candidates with RICE, and closing the GTM playbook

## What was done
Extended the `recommend-automation` agent skill:
- a step to decide whether a task belongs to a person, code or an agent;
- a named outcome metric for each automation;
- for several candidates: RICE scoring with every factor shown, ordering by type (constraint, improvement, new idea, test), committed / discovery / bet labels and at most three per quarter.

Added a trigger example. Closed the `gtm-playbook` project in its README, its digest, `WORKSPACE.md` and `BACKLOG.md`.

## Why
Last piece of the `gtm-playbook` project; section 16 of the methodologies had the method but no skill applied it.

## Result or decision
- RICE uses the scales Intercom published (impact 3 to 0.25, confidence 100%, 80% or 50%, effort in person-months).
- The score orders a list; it never replaces the type order or judgement, and a 50% confidence is called a guess.
- An automation proposal names the business number it should move; volume handled is not an outcome.

## Rules and context changed
- `agent/skills/recommend-automation/SKILL.md` — steps 3, 5 and 6, an example and a troubleshooting line.
- `evals/skills/recommend-automation.yaml` — one trigger example.
- `projects/gtm-playbook/`, `WORKSPACE.md`, `BACKLOG.md` — project closed.
- No context document changed: the method was already in section 16 (#76).

## Follow-ups
Owner items in `BACKLOG.md`: approve the plan assumptions, `hired_at` in the owner data, CRM fields for success fit, a gold table of contacts per company.
