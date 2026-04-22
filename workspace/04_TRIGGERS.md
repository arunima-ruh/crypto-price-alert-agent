# Step 4 of 5 — Triggers

## Active Triggers

### T1 — On User Message (Always On)

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | Conversational                     |
| **Status**  | ✅ Always On                       |
| **Channel** | Chat                               |

**Sample User Queries This Trigger Handles:**

- "What is BTC doing today?"
- "Send me the latest crypto alert status."
- "Did ETH cross the threshold?"
- "Show today’s snapshot values."
- "What did the Telegram notifier send?"

---

### T2 — Scheduled: Daily Crypto Check

| Field           | Value                              |
|-----------------|------------------------------------|
| **Type**        | Scheduled                          |
| **Status**      | ✅ Active                          |
| **Frequency**   | Daily                              |
| **Time**        | 09:00 IST                          |
| **Cron**        | `0 9 * * *`              |

**What It Does:**

- Fetches BTC and ETH prices from CoinGecko
- Compares today’s prices with yesterday’s snapshot
- Writes snapshot and alert rows, then sends Telegram for triggered alerts

---

## Trigger Summary

| Trigger ID | Type       | Frequency             | Status |
|------------|------------|-----------------------|--------|
| T1         | User Msg   | Always on             | ✅     |
| T2         | Scheduled  | Daily at 09:00 IST    | ✅     |
