with latest as ({{ latest_version('bronze', 'signals_account_signals', 'signal_id') }})

select
    cast(signal_id as integer) as signal_id,
    cast(company_id as integer) as company_id,
    signal_type,
    source_name,
    cast(occurred_at as date) as occurred_at,
    cast(detected_at as date) as detected_at,
    _batch_id as last_seen_batch_id
from latest
