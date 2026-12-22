# Study guide: GTM and AI engineering, with this repository as the proof

Each row links a concept to a source worth reading, to where this repository applies it, and to an exercise. The point is to learn by checking real code, and to be able to show it. The guide says plainly what is missing: a concept with no code here is not claimed.

**Status:** `built` = code or documents exist and are tested · `partial` = part of it exists, the row says what is missing · `gap` = planned, nothing here yet · `left out` = decided against, with the reason.

Sources were read before being listed. Vendor articles are marked **(vendor)**: they are good for vocabulary and mechanics, and their numbers are claims, not evidence.

## What a GTM engineer does

RevOps keeps the revenue system correct: definitions, CRM, routing, forecast. A GTM engineer builds new automated pieces on top of it: signals, enrichment, scoring, outreach support. The two overlap heavily; one [newsletter analysis](https://revengine.substack.com/p/gtm-engineers-okay-so-what-now) says nine in ten GTM engineer responsibilities also appear in RevOps job postings, without naming its dataset. The difference is emphasis, so this repository treats GTM engineering as a layer over the RevOps foundation, not a replacement.

## Part 1: GTM engineering

| Concept | In one sentence | Source | Here | Status | Exercise |
|---|---|---|---|---|---|
| Ideal customer profile | Who can buy **and** succeed after buying | [methodologies, section 1](../standards/revops-methodologies.md) | [`icp`](../../context/rules/icp.md), [`icp-analysis`](../../agent/skills/icp-analysis/SKILL.md) | built | Name one company that converts well and churns fast. Which rule should catch it? |
| Customer journey | One path from lead to expansion, read as volume, conversion and time | [methodologies, section 13](../standards/revops-methodologies.md) | [`customer-journey`](../../context/concepts/customer-journey.md) | built | Explain why monthly volumes cannot be divided into a conversion rate. |
| Lead routing | The right owner, by segment and capacity | [`lead-routing`](../../context/concepts/lead-routing.md) | [`route.py`](../../automations/lead-routing/route.py) | built | Find what happens when every owner is full. |
| Buying signals | A dated fact that says "why now" for an account | [Unify on signal expiry](https://www.unifygtm.com/explore/signal-decay-half-life-of-buying-signals) (vendor) | [`buying-signals`](../../context/rules/buying-signals.md), [`signals.py`](../../generator/signals.py) | built, on simulated signals | Why does a window count from the day the event happened, not the day it was noticed? |
| Account prioritisation | Fit says who, signals say when; both are needed | [Unify on composite scoring](https://www.unifygtm.com/explore/composite-account-scoring-signal-led-outbound) (vendor) | [`account_priority.sql`](../../pipeline/dbt/models/gold/account_priority.sql), [`account-priority`](../../agent/skills/account-priority/SKILL.md) | built, windows not calibrated | Find a company with a strong signal in the band `not_fit`. Should an SDR call it? |
| Waterfall enrichment | Ask one data provider at a time and stop at the first accepted answer | [Hunter on waterfalls](https://hunter.io/blog/waterfall-enrichment/) (vendor) | [project plan](../../projects/gtm-engineering/README.md) | gap | Why does putting the cheapest provider first hurt quality? |
| Personalised outreach | A draft built only on evidence, sent by a person | [`prospecting`](../../context/rules/prospecting.md) | [`prospecting-drafts`](../../automations/prospecting-drafts/SPEC.md) | built | Find the check that rejects a number that was not in the input. |
| Impact measurement | Volume handled is not the result obtained | [methodologies, section 12](../standards/revops-methodologies.md) | [`automation-impact`](../../agent/skills/automation-impact/SKILL.md) | built | Write the metric that would prove a signal is worth keeping. |

## Part 2: AI engineering

| Concept | In one sentence | Source | Here | Status | Exercise |
|---|---|---|---|---|---|
| Tool use | The model asks, the code decides and runs | [ADR-0006](../adr/0006-four-agent-tools-and-two-model-tiers.md) | [`agent.py`](../../agent/agent.py), [`agent/tools/`](../../agent/tools) | built | Find where a tool outside the intent's list is refused. |
| Structured output | A fixed shape, checked by code and not by trust | [prompt patterns](../standards/prompt-patterns.md) | [`ai_step.py`](../../automations/_lib/ai_step.py) | built | Break one field of a qualification and see where it lands. |
| Agent loop and budget | A limit on calls, so a loop always ends | [ADR-0015](../adr/0015-agent-loop-is-model-agnostic.md) | [`agent.py`](../../agent/agent.py) | built | What does the agent answer when the budget runs out? |
| Guardrails | Rules enforced outside the model | [ADR-0005](../adr/0005-enforce-rules-outside-the-model.md) | [`query_gold.py`](../../agent/tools/query_gold.py), [`controls.py`](../../automations/_lib/controls.py) | built | Try to read `silver` with the query tool. |
| MCP | One protocol to offer tools to any agent | [ADR-0017](../adr/0017-mcp-server-speaks-json-rpc-by-hand.md) | [`server.py`](../../mcp_server/server.py) | partial: no real client has connected | Send a `tools/list` message by hand. |
| Keyword retrieval | Rank text by shared words (BM25) | [ADR-0012](../adr/0012-bm25-in-plain-python-for-now.md) | [`retrieve.py`](../../agent/rag/retrieve.py) | built | Ask the same thing with and without the document's own words. |
| Hybrid retrieval and reranking | Add meaning-based search, then reorder the results | [Anthropic, Contextual Retrieval](https://www.anthropic.com/engineering/contextual-retrieval) | [ADR-0007](../adr/0007-lexical-retrieval-first.md) says when to add it | gap | Read the ADR: which measurement would justify vectors? |
| Retrieval evals | Did the search find what the answer needs? | [Ragas, context recall](https://docs.ragas.io/en/stable/concepts/metrics/available_metrics/context_recall/) | [`run_retrieval.py`](../../evals/run_retrieval.py) | partial: few paraphrased questions | Write five questions that avoid every word of the document. |
| Agent evals | Grade the outcome, on tasks taken from real failures | [Anthropic, Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents) | [`evals/`](../../evals/README.md) | partial: no answer was ever scored with a real model | A task passes 75% of the time. How often does it pass three times in a row? |
| Observability and cost | Tokens, latency and cost of every answer | [agent tools](../../agent/tools/README.md) | [`observability/`](../../observability/README.md) | partial: prices are empty, so cost is null | Why is an unknown cost logged as null and not zero? |
| Data quality | Known problems are counted, not hidden | [data modeling](../standards/data-modeling.md) | [`data_quality_snapshot`](../../pipeline/dbt/models/gold/data_quality_snapshot.sql) | built | Trace one injected issue from the generator to its count. |

### Two readings worth the time

- **Contextual Retrieval.** Adding a short context to each chunk before indexing, with both meaning-based and keyword search, cut failed retrievals by 49% in Anthropic's tests, and by 67% with reranking. The same post says a knowledge base under about 200,000 tokens can go whole into the prompt, with no retrieval. The `context/` folder is about 18,000 words, far below that, so "add vectors" is not the obvious next step here.
- **Demystifying evals.** Start with 20 to 50 tasks drawn from real failures; prefer code graders, use model graders where code cannot judge, and people to calibrate them. Quality evals start low and leave room to improve; regression evals should stay near 100%.

## Left out on purpose

| Topic | Why |
|---|---|
| Serving open models (vLLM, SGLang) | Nothing here needs a self-hosted model. It would show a tool, not solve a problem |
| Agent frameworks such as LangGraph | The loop is short and tested; plain Python is the repository's rule |
| ML training tools (scikit-learn, MLflow, DVC) | No model is trained. A fitted deal score would change this |
| Automatic sending of outreach | The agent advises and people act |
| Ready-made GTM skill packs | They would show someone else's work, and several public ones carry no license |

## How to use this guide

1. Pick one row. Read the source, then the file it links to.
2. Do the exercise and write the answer in your own words before checking the code.
3. Explain the concept aloud in two minutes, using Fernway as the example. If you cannot, the row is not learned yet.
4. When a `gap` is built, change its status and link in the same pull request.
