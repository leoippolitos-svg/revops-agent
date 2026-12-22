# GTM engineering

## What it is
Adds the go-to-market engineering layer to the repository, one pull request per piece, each paired with a row in the [study guide](../../docs/learning/gtm-engineering.md). It follows the finished `gtm-playbook` project, which brought the planning methods; this one brings the building blocks: buying signals, enrichment, and retrieval that survives other wording. It does not send messages, buy data or copy third-party skills.

| Piece | What it adds | State |
|---|---|---|
| Study guide | Concept, source, place in the repository, exercise | built |
| Buying signals | Signal rules, fictional signal data, a gold priority table and an agent skill | built |
| Waterfall enrichment | Simulated providers, with cost, source and quality of every value | planned |
| Retrieval on paraphrases | Harder eval cases, then a measured choice between the whole context in the prompt, synonyms and hybrid search | planned |

## Where it runs
Nowhere on its own: documents, gold models and agent skills. Nothing is scheduled.

## How to run it
`python tools/setup.py` builds the lakehouse, and `gold.account_priority` with it. Read it with `python agent/tools/query_gold.py`, or in the catalog.

## Rules
- [buying-signals](../../context/rules/buying-signals.md)
- [icp](../../context/rules/icp.md)
- [prospecting](../../context/rules/prospecting.md)
- [writeback-rules](../../context/rules/writeback-rules.md)

## Owner
RevOps lead.

## Status
In progress since 2026-12-22.
