"""External buying signals for the Fernway generator.

Plays the role of a signal provider: a feed that notices public events about a
company (it is hiring technicians, it has a new operations leader, it opened a
site). Nothing here is real and no row names a person.

Two dates per signal, on purpose. occurred_at is when the event happened and
detected_at is when the provider noticed it. A signal gets old from the day it
happened, but nobody could have used it before the day it was detected.
"""

import random
from datetime import date, timedelta

from billing_cs import WORLD_END

# signal type -> the kind of public page that would show it
SIGNAL_SOURCES = {
    "hiring_field_technicians": "job_board",
    "new_operations_leader": "company_news",
    "new_location": "company_news",
}
# How many signals a company gets over the whole simulated world, and how often.
SIGNALS_PER_COMPANY = [0, 1, 2, 3]
SIGNALS_PER_COMPANY_WEIGHTS = [0.35, 0.30, 0.20, 0.15]
MAX_DETECTION_DELAY_DAYS = 21


def make_account_signals(rng: random.Random, companies: list[dict]) -> list[dict]:
    """Call this on clean companies, before any duplicate is injected."""
    rows = []
    for company in companies:
        first_day = date.fromisoformat(company["created_at"])
        days = (WORLD_END - first_day).days
        for _ in range(rng.choices(SIGNALS_PER_COMPANY, weights=SIGNALS_PER_COMPANY_WEIGHTS)[0]):
            signal_type = rng.choice(list(SIGNAL_SOURCES))
            occurred = first_day + timedelta(days=rng.randrange(days))
            detected = occurred + timedelta(days=rng.randint(0, MAX_DETECTION_DELAY_DAYS))
            if detected > WORLD_END:
                continue  # noticed after the simulated world ends, so nobody ever sees it
            rows.append({
                "signal_id": len(rows) + 1,
                "company_id": company["company_id"],
                "signal_type": signal_type,
                "source_name": SIGNAL_SOURCES[signal_type],
                "occurred_at": occurred.isoformat(),
                "detected_at": detected.isoformat(),
            })
    return rows
