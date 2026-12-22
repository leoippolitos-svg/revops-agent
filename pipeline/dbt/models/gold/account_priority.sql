-- One row per company: does it fit, is there a reason to talk now, and who should act.
-- Bands and an order, not a score: there is no history yet to calibrate weights on.
-- The rules are owned by the buying-signals context document; a test compares the two.
with signal_rule (signal_type, window_days, is_strong) as (
    values
        ('form_mql', 30, true),
        ('form_other', 30, false),
        ('new_operations_leader', 90, true),
        ('new_location', 90, false),
        ('hiring_field_technicians', 60, false)
),

signal as (
    select company_id, signal_type, occurred_at
    from {{ ref('account_signal') }}
    union all
    -- A form is a signal Fernway already owns. Marketing's flag says how strong it is.
    select
        c.company_id,
        case when f.marketing_mql_flag then 'form_mql' else 'form_other' end,
        f.submitted_at
    from {{ ref('form_submission') }} as f
    join {{ ref('contact') }} as c on c.contact_id = f.contact_id
),

-- One row per company and type, so three job adverts are one reason and not three.
active_type as (
    select s.company_id, s.signal_type, r.is_strong, max(s.occurred_at) as last_at
    from signal as s
    join signal_rule as r on r.signal_type = s.signal_type
    where date_diff('day', s.occurred_at, {{ data_as_of() }}) between 0 and r.window_days
    group by 1, 2, 3
),

active as (
    select
        company_id,
        count(*) as active_signal_types,
        bool_or(is_strong) as has_strong_signal,
        max(last_at) as last_signal_at,
        string_agg(signal_type || ' (' || last_at || ')', ', ' order by last_at desc, signal_type) as active_signals
    from active_type
    group by 1
),

contract as (
    select company_id, bool_or(ended_at is null) as in_force
    from {{ ref('subscription') }}
    group by 1
),

deal as (
    select
        company_id,
        bool_or(stage not in ('closed_won', 'closed_lost')) as has_open_deal,
        bool_or(stage = 'closed_won') as has_won_deal
    from {{ ref('deal') }}
    where company_id is not null
    group by 1
),

contact_count as (
    select company_id, count(*) as known_contacts
    from {{ ref('contact') }}
    group by 1
),

described as (
    select
        c.company_id,
        c.name as company_name,
        c.owner_id,
        c.is_possible_duplicate,
        case
            when c.segment = 'mid_market' then 'primary'
            when c.segment = 'enterprise' or c.employee_count > 50 then 'secondary'
            else 'outside'
        end as fit,
        case
            -- A won deal with no subscription yet is a customer about to start, never a prospect.
            when coalesce(k.in_force, d.has_won_deal and k.company_id is null, false) then 'in_contract'
            when coalesce(d.has_open_deal, false) then 'open_deal'
            when k.company_id is not null then 'former_customer'
            else 'prospect'
        end as relationship,
        coalesce(n.known_contacts, 0) as known_contacts,
        coalesce(a.active_signal_types, 0) as active_signal_types,
        coalesce(a.has_strong_signal, false) as has_strong_signal,
        a.last_signal_at,
        a.active_signals
    from {{ ref('company') }} as c
    left join active as a on a.company_id = c.company_id
    left join contract as k on k.company_id = c.company_id
    left join deal as d on d.company_id = c.company_id
    left join contact_count as n on n.company_id = c.company_id
),

banded as (
    select
        *,
        case
            when fit = 'outside' then 'not_fit'
            when has_strong_signal or active_signal_types >= 2 then 'now'
            when active_signal_types = 1 then 'next'
            else 'watch'
        end as priority_band
    from described
)

select
    company_id,
    company_name,
    owner_id,
    relationship,
    fit,
    priority_band,
    row_number() over (order by
        case priority_band when 'now' then 1 when 'next' then 2 when 'watch' then 3 else 4 end,
        case fit when 'primary' then 1 when 'secondary' then 2 else 3 end,
        active_signal_types desc,
        last_signal_at desc nulls last,
        company_id
    ) as attention_order,
    active_signal_types,
    has_strong_signal,
    last_signal_at,
    active_signals,
    known_contacts,
    is_possible_duplicate
from banded
