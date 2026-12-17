-- One row per month with how many companies, deals and subscriptions reached each moment of
-- the customer journey in that month, and how long the two long handoffs took. Conversion is
-- not here on purpose: it needs cohorts, and those live in funnel_conversion_monthly.
-- Moments with no data source (adoption, expansion) have no column: a missing number is
-- better than an invented one.

with forms as (
    -- Lead and MQL: the same counts as mql_monthly, by the month of the submission.
    select
        cast(date_trunc('month', submitted_at) as date) as month,
        count(*) as form_submissions,
        count(*) filter (where marketing_mql_flag) as marketing_mqls
    from {{ ref('form_submission') }}
    group by 1
),

stage_entries as (
    -- The deal stages that are journey moments, by the month the deal entered them.
    select
        cast(date_trunc('month', entered_at) as date) as month,
        count(distinct deal_id) filter (where stage = 'qualification') as deals_qualified,
        count(distinct deal_id) filter (where stage = 'proposal') as deals_reached_proposal,
        count(distinct deal_id) filter (where stage = 'closed_won') as deals_signed
    from {{ ref('deal_stage_history') }}
    group by 1
),

signed as (
    -- Days from entering qualification to signing, for each deal that signed.
    -- A deal can only enter a stage once, so min() just picks that one date.
    select
        deal_id,
        min(entered_at) filter (where stage = 'closed_won') as signed_at,
        min(entered_at) filter (where stage = 'qualification') as qualified_at
    from {{ ref('deal_stage_history') }}
    group by deal_id
    having min(entered_at) filter (where stage = 'closed_won') is not null
),

signed_time as (
    select
        cast(date_trunc('month', signed_at) as date) as month,
        median(date_diff('day', qualified_at, signed_at)) as median_days_qualified_to_signed
    from signed
    -- Deals with stage dates out of order would give negative days; leave them out.
    where qualified_at is not null and qualified_at <= signed_at
    group by 1
),

live as (
    -- Go-live, joined to the deal the subscription carries, to time the signed-to-live handoff.
    select
        m.subscription_id,
        m.reached_at as live_at,
        d.closed_at as signed_at
    from {{ ref('onboarding_milestone') }} as m
    join {{ ref('subscription') }} as s on s.subscription_id = m.subscription_id
    left join {{ ref('deal') }} as d on d.deal_id = s.deal_id and d.stage = 'closed_won'
    where m.milestone = 'go_live'
),

live_month as (
    select
        cast(date_trunc('month', live_at) as date) as month,
        count(distinct subscription_id) as subscriptions_live,
        -- Only subscriptions whose deal is known and closed before go-live are timed.
        median(date_diff('day', signed_at, live_at)) filter (where signed_at <= live_at)
            as median_days_signed_to_live
    from live
    group by 1
),

months as (
    -- Every month that has at least one journey event, so a quiet moment shows as zero.
    select month from forms
    union
    select month from stage_entries
    union
    select month from live_month
)

select
    mo.month,
    coalesce(f.form_submissions, 0) as form_submissions,
    coalesce(f.marketing_mqls, 0) as marketing_mqls,
    coalesce(e.deals_qualified, 0) as deals_qualified,
    coalesce(e.deals_reached_proposal, 0) as deals_reached_proposal,
    coalesce(e.deals_signed, 0) as deals_signed,
    coalesce(l.subscriptions_live, 0) as subscriptions_live,
    t.median_days_qualified_to_signed,
    l.median_days_signed_to_live
from months as mo
left join forms as f on f.month = mo.month
left join stage_entries as e on e.month = mo.month
left join signed_time as t on t.month = mo.month
left join live_month as l on l.month = mo.month
