---
date: 2026-12-22
type: context
pr: "#84"
author: leoippolitos-svg
---

# Buying signal windows and strengths approved

## What was done
Moved the `buying-signals` context document from draft to canonical. No window, strength or band changed, so `gold.account_priority` is the same.

## Why
The document was draft only because its values were assumptions waiting for the owner.

## Result or decision
- The repository owner confirmed the values, on behalf of the approving teams of the fictional company: forms 30 days, hiring 60, new operations leader and new location 90. A form flagged as MQL and a new operations leader are strong; the rest are normal.
- Approved does not mean proven. The document and the `account-priority` skill still say the values are not tested against results.

## Rules and context changed
- `context/rules/buying-signals.md`: canonical.
- `context/index.yaml`: the same status.

## Follow-ups
- Measure the lift of each signal, in `BACKLOG.md`. The simulated external signals are random, so they cannot show a real one.
