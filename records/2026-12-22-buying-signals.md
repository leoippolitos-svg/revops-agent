---
date: 2026-12-22
type: data
pr: "#83"
author: leoippolitos-svg
---

# Buying signals and an order of attention for accounts

## What was done
Added the `buying-signals` rules, a simulated signal provider in the generator, `silver.account_signal`, `gold.account_priority`, the `account-priority` agent skill and eval cases. The router now accepts questions about buying signals and prospects.

## Why
The repository could say who fits (`icp`) and what a message may say (`prospecting`), but not which company to contact now, or why.

## Result or decision
- Fit, signals and relationship stay separate. The result is a band and an order a person can explain, not a multiplied score, because there is no history to calibrate weights on.
- Each signal has a window counted from the day it happened: 30 days for forms, 60 for hiring, 90 for a new leader or site. **These are assumptions for the owner to confirm**, so the document is draft.
- Customers, companies with an open deal and former customers never appear as prospects.
- On the data of 2026-01-24, 13 of 198 prospects are in `now` and 19 in `next`.
- A test reads the windows from the document and compares them with the SQL, and another recounts every company in Python.

- The rules document is found through the `reference` category of the context search, not the default one, which covers only concepts. A test covers that path, and the data map points to the document.

## Rules and context changed
- `context/rules/buying-signals.md`: new, draft.
- `context/crm/data-map.md`: the new gold table.
- `context/areas/area-sdr.md`: where an SDR finds who to contact first.

## Follow-ups
- Confirm the windows and strengths, then measure the lift of each signal. The external signals are random in the simulation, so they cannot show a real lift.
- Opt-outs are not in the data.
- An existing local lakehouse needs `python tools/setup.py` once, to load the new source.
