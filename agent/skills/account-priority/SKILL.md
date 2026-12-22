---
name: account-priority
description: "Lists which companies to contact first, from their fit and the buying signals that are still valid, with the reason and who should act on each. Use when someone asks which accounts to contact this week, which companies show buying signals, who SDRs should prospect first, or why an account is a priority. Not for ranking open deals or for churn risk."
---

# Account priority

Rules: the `buying-signals` context document. Table: `gold.account_priority`.

## Steps

1. Read `buying-signals`. Take the data date from `gold.data_quality_snapshot.as_of`; every window is counted to that day, not to today.
2. Decide who is asking. For an SDR list, keep `relationship = 'prospect'`. For a seller use `open_deal`, for Customer Success `in_contract`. Never mix them in one list.
3. Keep the bands `now` and `next`, ordered by `attention_order`. Show at most ten, with the real total next to it.
4. For each company give the reason in words from `active_signals`: which event and its date. Name its owner with the map tool.
5. Set apart, never drop in silence: possible duplicates (check before contact) and companies with no known contact (find one first).
6. Say it is an order of attention, not a probability, and that the windows are approved starting values, not yet tested against results.
7. End with what a person does next. Do not write or send the message: a draft follows the `prospecting` rules in its own automation.

## Example

"Which accounts should SDRs contact this week?" Ten prospects out of the total in `now`, each with its event ("new operations leader, 12 days before the data date"), its owner and its number of known contacts; below them, the possible duplicates to check first.

## Troubleshooting

- **A company with many signals is missing**: it is `not_fit`, or it is a customer or has an open deal, so it belongs to another team's list.
- **The list is short**: signals expire. Say how many are in `watch` instead of widening the windows.
- **Someone asks for a conversion rate by signal**: gold does not hold it yet; say so.
