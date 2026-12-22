# GTM engineering: context

## Summary
The study guide is built. Buying signals come next, then waterfall enrichment and retrieval on paraphrased questions. All of it is advice for people: nothing sends a message or writes to the CRM.

## Session history

Newest first. One digest per session, in the format of the `session-closing` context document.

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
