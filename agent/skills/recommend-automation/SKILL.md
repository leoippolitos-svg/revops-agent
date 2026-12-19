---
name: recommend-automation
description: "Spots a recurring manual question or task that should become an automation, drafts the spec outline under the automation standard, and orders several candidates with RICE and the outcome each should move. Use when someone asks the same question every week, says a task is repetitive, asks what could be automated, or asks which automation to build first."
---

# Recommend an automation

Method for ordering candidates: section 16 of `docs/standards/revops-methodologies.md`.

## Steps

1. Confirm it recurs: the same question or task at least monthly, with the same inputs.
2. Check the run catalog and `automations/` for something that already does it.
3. **Pick who should do it.** A person, code or an agent. If the task is still changing each time it is done, it stays with a person until the steps are stable ("do things that don't scale" first). Then code for fixed rules, and an agent only where judgment is needed within written rules.
4. Draft the outline in the shape of an automation spec: problem, trigger, inputs (gold only), rules (linked context documents), effects, failure behaviour, must never, dry run.
5. **Name the outcome.** Say which business number the automation should move (for example time from signed to live, or MQL-to-deal rate) and how `automation-impact` will measure it after launch. Volume handled is not an outcome.
6. **When there are several candidates, order them:**
   - Score each with RICE: reach (records or people affected per month), impact (3 massive, 2 high, 1 medium, 0.5 low, 0.25 minimal), confidence (100%, 80% or 50%), effort (person-months). Score = reach × impact × confidence ÷ effort. Show every factor, not only the score.
   - Order by type before score: first what removes a constraint on the plan, then improvements to what exists, then new ideas, then controlled tests.
   - Label each: committed (owner, metric, being built), discovery (being explored) or bet (a hypothesis, said to be one).
   - Recommend at most three for the quarter, and say which to stop if a new one comes in.
7. If it writes anywhere, say it needs a write-back authorization and a decision record; if it compares sources, say it follows the audit standard.
8. Hand it to a person as a proposal; the agent never creates or runs automations.

## Example

"Every Monday someone checks deals won without a subscription." "The reconciliation audit already does it weekly; see its card in the run catalog."

"Which of these three should we build first: a stuck-onboarding alert, an MQL enrichment step, a weekly win-loss digest?" "The stuck-onboarding alert first: it removes a constraint (customers stuck before go-live are the likeliest to churn), reach 12 subscriptions a month, impact 2, confidence 80%, effort 0.5 person-months, score 38; outcome: median days from signed to live. The enrichment step is an improvement (score shown); the win-loss digest is a bet, because no loss reason exists in the data yet."

## Troubleshooting

- **The task needs judgment each time**: it is a skill, not an automation (ADR-0009).
- **A score looks precise**: RICE orders a list; with a confidence of 50% the score is a guess and the answer says so.
