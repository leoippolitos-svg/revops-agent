---
date: 2026-12-22
type: process
pr: "#82"
author: leoippolitos-svg
---

# A study guide that maps GTM and AI engineering to this repository

## What was done
Added `docs/learning/gtm-engineering.md`: each concept with a source, the file that applies it here, an honest status and an exercise. Opened the `gtm-engineering` project with the pieces that follow. Corrected the retrieval numbers in the README and in two documents, which still described the set before the customer-journey cases were added.

## Why
The owner is moving from RevOps to GTM and AI engineering and wants the repository to be both the place to learn and the proof.

## Result or decision
- The AI engineering side is mostly built; the GTM side lacks signals, account priority and enrichment, which become the next pieces.
- The retrieval eval has 54 cases and scores Hit@3 0.981 and MRR 0.880, above its targets, with one miss ("Is MRR before or after discounts?").
- Fourteen questions worded away from the documents reached Hit@3 0.64. They are a hint written by the agent, not part of the eval yet.
- Model serving, agent frameworks and ML tooling are left out, because no problem here needs them.

## Rules and context changed
None. No business rule changed.

## Follow-ups
Buying signals, waterfall enrichment and paraphrased retrieval cases, in `BACKLOG.md`.
