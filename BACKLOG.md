# Backlog

Pending items that must not get lost between sessions. Never delete a line: move it to Done with the date and the pull request.

## Open

- Run `agent/agent.py --ask` once with a real key, then the first scored evals (context A/B, skill triggers, answer quality).
- Connect a real MCP client to `mcp_server/server.py`.
- Confirm the funnel-review thresholds and owner teams (currently accepted assumptions, see `memory/decisions/`).
- Replace the placeholder benchmarks with sourced figures (three sourced rows added 2026-12-17; six placeholders remain).
- Approve the values in `context/company/plan-assumptions.md` (the business review runs on computed defaults until then).
- Add `hired_at` to the owner data so seller ramp can be measured (capacity-planning assumes it today).
- ICP: CRM fields for the five success-fit checks, and a gold table of contacts per company for buying-group coverage.
- Evaluate Dokploy for hosting tests, use and demos.
- Host the web chat app when a host and a key exist (ADR-0022).
- Pin the AI security review action to a commit, add the secret, then switch the pipeline on (docs/standards/security-review-pipeline.md).
- Decide whether question text may be kept for usage analysis (memory/query-history.README.md).
- GTM engineering: measure the lift of each signal (deals opened within 90 days, with and without it).
- GTM engineering: waterfall enrichment with simulated providers, tracking cost, source and quality of each value.
- Retrieval: add paraphrased questions to the eval set (a first try of 14 reached Hit@3 0.64), then compare the whole context in the prompt, synonyms and hybrid search (ADR-0007).

## Done

- 2026-12-22: GTM engineering: signal windows and strengths confirmed by the owner, `buying-signals` is canonical (#84).
- 2026-12-22: GTM engineering: buying signals, with rules, fictional data, a gold priority table and a skill (#83).
- 2026-12-19: GTM playbook built: journey, business review, journey gold table, capacity planning, qualitative ICP, RICE (#76 to #81).
- 2026-10-31: gold models for cost per MQL, MQL to deal, health band, tickets and time to go-live.

- 2026-10-31: README rewritten for newcomers (#45, #48).
- 2026-10-31: first finished analysis, new MRR in December (#47).
- 2026-10-31: context organised by company, area, metrics, CRM and rules (#49).
- 2026-10-31: parity with the original agent, PRs #50 to #61.
