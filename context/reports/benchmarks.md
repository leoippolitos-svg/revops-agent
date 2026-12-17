---
id: benchmarks
title: External benchmarks
kind: benchmark
owner_team: RevOps
status: draft
last_reviewed: 2026-12-17
related: [metrics-sales, metrics-customer-success, metrics-marketing]
---

# External benchmarks

## Purpose

Market reference values the agent may put next to a Fernway number, always labelled as external. The agent reads it only when a question asks "is that good?" or "how do we compare?". Internal history is not here: it is in each metrics document. RevOps owns it and reviews it once a year; a value without a source and a year is removed.

## How the agent uses them

- Show the internal number first, then the benchmark, with its source and year: "our win rate is 42%; the reference range is 20% to 30% (source, year)".
- Never use a benchmark as a target. Targets are in [[doc:okrs]].
- If no benchmark matches the exact metric and segment, say there is none rather than stretching a near one.
- **Status draft:** the values below are fictional placeholders for the fictional company. Replace each with a sourced figure before using this repository for real.

## Benchmarks

| Area | Metric | Median | Top quartile | Source | Year |
|---|---|---|---|---|---|
| Sales | Win rate, B2B SaaS mid-market | 20% | 30% | placeholder | n/a |
| Sales | Sales cycle, mid-market, days | 60 | 40 | placeholder | n/a |
| Customer Success | Monthly MRR churn, SMB | 3% | 1.5% | placeholder | n/a |
| Customer Success | Net revenue retention, yearly | 100% | 115% | placeholder | n/a |
| Marketing | MQL to opportunity | 15% | 25% | placeholder | n/a |
| Onboarding | Days to go-live, mid-market | 45 | 30 | placeholder | n/a |
| SDR | Ramp time, months (survey average, not a median) | 3.0 | n/a | The Bridge Group, SDR Metrics Report | 2025 |
| Sales | Buying group size for a complex B2B solution, people | 6 to 10 | n/a | Gartner, B2B buying journey research (summary page) | read 2026-12 |
| Product | Share of features rarely or never used | 80% | n/a | Pendo, Feature Adoption Report (Pendo's own customer base) | 2019 |

## Sources

A real version cites public SaaS benchmark surveys and reports by name and year. Each row must name one; until then the status stays draft and the agent says the values are placeholders.

The last three rows are sourced. Each carries the limit of its source, and the agent repeats that limit when it uses the row:

- **SDR ramp** is an average across surveyed companies, not a promise for one hire.
- **Buying group size** comes from Gartner's public summary, not the full research; other firms count more people, so it is a floor for complex deals, not a universal count.
- **Unused features** is measured only on tagged features of Pendo's own customers.

Not added, because no primary source was found yet: account executive ramp time (secondary sites quote 5 to 6 months from The Bridge Group), headcount split by function per revenue band, and pipeline coverage ratios (vendor blogs quote 3x to 4x of the remaining target). Pipeline coverage is a planning assumption, see `docs/standards/revops-methodologies.md`, not a benchmark.
