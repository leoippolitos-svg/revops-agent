---
name: capacity-planning
description: "Plans backwards from a revenue target: how many deals must be signed and in each stage each month, how many ramped sellers that takes, and when new sellers would have to start, with ramp written as an assumption and a range instead of one number. Use when someone asks how many sellers or SDRs we need, whether the team can hit the target, when to hire, or what the pipeline must look like each month to reach a goal."
---

# Capacity planning

Method: section 15 of `docs/standards/revops-methodologies.md`. Values: the funnel and capacity rows of `plan-assumptions`. Target: `okrs`.

## Steps

1. **Fix the target and the horizon.** Take the target from `okrs` (or the one the person names, labelled as theirs) and the months left. Query the current value; the gap is what the plan must produce.
2. **From revenue to signed deals.** New MRR needed per month ÷ (average yearly deal value ÷ 12) = signed deals per month. Add the churn the retention row expects, because lost MRR must be won back too.
3. **Backwards through the stages.** For each month of the horizon, divide signed deals by the win rate and each earlier conversion, and shift each step back by the days in stage. The result is a table: how many deals must enter qualification, discovery and proposal in which month. Deals needed before today are already late: say so.
4. **From deals to ramped sellers.** Signed deals per month ÷ deals one ramped seller signs per month = ramped sellers needed, per team (sales and enterprise apart, never pooled).
5. **Compare with today.** Current sellers per team from `owner_directory`, and open deals per seller from `owner_workload` against the limits in `lead-routing`. A team over its open-deal limit is short of capacity even if the deal count looks fine.
6. **Hires and start dates.** If ramped sellers fall short, find the month each new seller must start so that, with the ramp curve, they produce in time. A seller who would ramp after the horizon does not help this target: say it plainly.
7. **Give a range.** Low, middle and high, from the range of win rates and of deals per seller. Never one number.
8. **Write the assumptions** at the top of the answer, each marked approved or "default assumption, not approved", and say what would change the plan most.

## Rules

- Team totals by default. Numbers per seller go only to the roles `agent-security` allows; everyone else gets the team figure.
- Ramp is at least onboarding plus one sales cycle. Never plan a new hire at full output from the start date.
- The plan proposes; hiring is a decision for people. The agent never creates a role, a request or a record.
- Attrition is not in the data: say "no departures assumed" in every plan.
- If the deals needed per seller are far above anything in history, the answer is "the target is not reachable with this team and these rates", not a forced hiring plan.

## Example

"How many sellers do we need to hit the Q4 new MRR target?" Answer: $25,000 a month ÷ ($30,000 ÷ 12) ≈ 10 signed deals a month; at a 35% win rate, about 29 deals must reach a decision (won or lost) each month, and more must have entered qualification a cycle earlier. At 1.5 deals per ramped seller a month, the sales team needs about 7 ramped sellers against 5 today. With a 3-month default ramp, the two missing sellers would have to have started three months before Q4, so the plan for Q4 is short in every case; the range and the assumptions follow.

## Troubleshooting

- **No closed deals per owner in the window**: the deals-per-seller default cannot be computed; ask for an approved value instead of guessing.
- **Mixed teams**: enterprise deals are fewer and larger; plan each team on its own rates.
- **The target changes mid-horizon**: rerun from step 1; never patch a previous plan.
