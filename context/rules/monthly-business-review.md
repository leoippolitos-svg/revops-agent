---
id: monthly-business-review
title: Monthly business review
kind: process
owner_team: RevOps
status: draft
last_reviewed: 2026-12-17
related: [plan-assumptions, okrs, customer-journey, funnel-stages]
---

# Monthly business review

## Purpose

How Fernway runs its monthly business review: a meeting where the revenue leaders read the month against the plan, agree on one diagnosis and leave with a few owned actions. The agent reads it when someone asks it to prepare the review; the method behind it is section 14 of `docs/standards/revops-methodologies.md`, and the steps for the agent are in the `monthly-business-review` skill. It is not a report of activities. RevOps owns it; a change to the agenda needs the approval of the revenue leaders.

## Steps

1. **When**: in the first week of the month, about the last closed month. A month in progress is never reviewed.
2. **Who**: the RevOps lead presents, because the presenter must be neutral about every team. The heads of Marketing, Sales, Onboarding and Customer Success attend, with the owners of open actions.
3. **Before the meeting**: the pack is prepared from the template below, compared with [[doc:plan-assumptions]] and [[doc:okrs]], and shared a day in advance. Prepare it with the `monthly-business-review` agent skill and ship it as an analysis pull request in `analyses/<YYYY-MM>-business-review/`.
4. **In the meeting** (60 to 90 minutes): review last month's actions first, then go through the pack. The discussion is about the dominant bottleneck, not every breakdown.
5. **After the meeting**: the approved actions, with owner, date and success metric, are written into the pack's folder before the pull request merges. That file is where next month's review starts.
6. **Between reviews**: the actions are followed in one-on-ones and weekly team rituals, not in a new meeting.

## Template

The pack has these sections, in this order:

1. **Last month's actions**: each action with its owner, its date and done, late or dropped, with the reason.
2. **Three messages**: what the month says, in three sentences a leader can repeat.
3. **Method note**: the data date, which cohorts are mature, which assumptions are defaults and not approved, and any pro-rating.
4. **Journey against the plan**: for each moment of [[concept:customer-journey]], volume, conversion and time, next to the assumption and the same month a year earlier. Ending MRR [[gold.mrr_monthly.ending_mrr_usd]] against its target.
5. **Diagnosis**: the dominant bottleneck, then its breakdown by team, channel or segment, with n.
6. **Recovery scenarios**: what it takes to reach the target from here, as a low, middle and high case.
7. **Actions**: at most three, each with one owner, a date and the metric that will show it worked.
