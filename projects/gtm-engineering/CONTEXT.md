# GTM engineering: context

## Summary
The study guide and the buying signals are built. Waterfall enrichment and retrieval on paraphrased questions are planned, not started. All of it is advice for people: nothing sends a message or writes to the CRM.

## Session history

Newest first. One digest per session, in the format of the `session-closing` context document.

- **Digest, date:** 2026-12-22 (third)
- **Context:** the owner reviewed the signal windows and strengths.
- **What was done:** moved `buying-signals` from draft to canonical, with no value changed.
- **Result:** the agent treats the windows as approved starting values, and still says they are not tested against results.
- **Decision:** forms 30 days, hiring 60, new operations leader and new location 90; a flagged form and a new leader are strong, the rest normal.
- **Open items:** the lift of each signal is not measured yet; opt-outs are not in the data.
- **Where the detail is:** `context/rules/buying-signals.md`, `records/2026-12-22-buying-signals-approved.md`.
- **Catalog:** nothing runs.

- **Digest, date:** 2026-12-22 (second)
- **Context:** second piece of the project, buying signals.
- **What was done:** wrote the rules, a simulated signal provider, the silver and gold models, the agent skill and the eval cases.
- **Result:** on the data of 2026-01-24, 198 of 309 company records are prospects; 13 of them are in `now`, 19 in `next`, 112 in `watch` and 54 outside the profile. The router used to refuse questions about buying signals as "not about revenue"; it now accepts them.
- **Decision:**
  - Bands and an order, not a multiplied score: there is no history to calibrate weights on.
  - The window counts from the event, not from its detection.
  - A won deal with no subscription yet counts as a customer, so an SDR never contacts it.
  - The windows and strengths are assumptions, so the document stays draft.
- **Open items:** the owner confirms the windows and strengths; the lift of each signal is not measured yet; opt-outs are not in the data.
- **Where the detail is:** `context/rules/buying-signals.md`, `records/2026-12-22-buying-signals.md`.
- **Catalog:** nothing runs.

- **Digest, date:** 2026-12-22
- **Context:** the owner collected short videos about AI engineering projects and asked for GTM engineering content in the repository, to learn it and to show it.
- **What was done:** watched the material, read the primary sources it cites, researched GTM engineering (role, signals, enrichment, public repositories) and compared everything with what exists here. Wrote the study guide.
- **Result:** the material covers retrieval, evals, MCP and agents, most of which is built here. The real gaps are on the GTM side: signals, account priority and enrichment. A test with 14 questions worded away from the documents found the right document in the top 3 for 9 of them (0.64), against 0.98 on the 54 cases of the eval set. The 14 were written by the agent in one sitting, so this is a hint, not a measurement.
- **Decision:**
  - Vendor scoring weights and signal half-lives are not adopted as facts: the sources call them starting points to calibrate.
  - Public GTM skill packs are read for ideas only; several have no license.
  - Model serving, agent frameworks and ML tooling are left out, with reasons in the guide.
- **Open items:** the three pieces after the guide, listed in `README.md` and `BACKLOG.md`.
- **Where the detail is:** `docs/learning/gtm-engineering.md`, `records/2026-12-22-gtm-engineering-study-guide.md`.
- **Catalog:** nothing runs.
