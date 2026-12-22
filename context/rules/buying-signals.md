---
id: buying-signals
title: Buying signals and account priority
kind: rule
owner_team: Sales
status: canonical
last_reviewed: 2026-12-22
related: [icp, prospecting, area-sdr, lead-routing]
---

# Buying signals and account priority

## Purpose

Which events count as a reason to contact a company now, how long each one stays valid, and who acts on it. SDRs and sellers use it to choose which accounts to work first; the agent reads it when asked "which accounts should we contact this week" or "why is this account a priority". Fit comes from [[doc:icp]] and what a message may say from [[doc:prospecting]]; neither is repeated here. Sales owns it with Marketing and RevOps. The windows and the strong or normal labels were approved on 2026-12-22 as starting values; they are a decision, not yet tested against Fernway's own results.

## Rules

### Signals and windows

A signal is a dated event about a company. It is active from the day it happened until its window ends, and then it stops being a reason to act.

| Signal | Meaning | Window (days) | Strength |
|---|---|---|---|
| `form_mql` | a contact filled a form and Marketing marked it as an MQL | 30 | strong |
| `form_other` | a contact filled a form, without Marketing's flag | 30 | normal |
| `new_operations_leader` | the company has a new head of operations or field service | 90 | strong |
| `new_location` | the company opened a site | 90 | normal |
| `hiring_field_technicians` | the company is hiring field technicians | 60 | normal |

- The window counts from [[silver.account_signal.occurred_at]], not from the day the provider noticed the event, so a late detection does not make old news look fresh.
- An expired signal stays in the data. Only the action changes.
- The same type twice counts once: three job adverts are one reason, not three. A form with Marketing's flag and one without it are two types; that can move a company up inside `now`, never into it, because the flagged form is already strong.

### Priority

- **Fit**, in [[gold.account_priority.fit]]: `primary` is mid-market, `secondary` is enterprise or `smb` above 50 employees, `outside` is everyone else.
- **Band**, in [[gold.account_priority.priority_band]]: `now` is a fitting company with one strong signal or two different types; `next` has one normal signal; `watch` fits and has no active signal; `not_fit` is outside the profile, whatever its signals.
- **Order**, in [[gold.account_priority.attention_order]]: band, then fit, then number of different signals, then the most recent. It is an order of attention, never a probability of buying.

### Who acts

| Relationship | Who acts | What a signal means |
|---|---|---|
| `prospect` | SDR | a reason for a first contact |
| `open_deal` | the deal's owner | news to use in the open conversation; no SDR contact |
| `in_contract` | Customer Success | a possible expansion; no SDR contact |
| `former_customer` | the account owner decides | read why it left before any contact |

- A company flagged in [[gold.account_priority.is_possible_duplicate]] is checked before contact: its other record may be a customer.
- A deal with no company in the CRM ([[gold.data_quality_snapshot.deals_without_company]]) cannot be matched, so its company can look like a prospect. The SDR checks the CRM for an open deal before the first contact.
- A company with no known contact needs one found first, see [[gold.account_priority.known_contacts]].
- A person decides every contact. Nothing is sent, assigned or written to the CRM from this list.
- Opt-outs are not in the data, so the SDR checks them in the CRM before any contact.

### Testing the starting values

Every quarter, compare how many companies opened a deal within 90 days with and without each signal, with the number of cases. A signal that makes no difference is removed. A signal with fewer than 10 cases changes nothing.

## Owner and approvers

Sales owns this document. A change to a window, a strength or a band needs Marketing and RevOps approval, and changes [[gold.account_priority]] in the same pull request.
