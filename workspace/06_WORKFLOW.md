# Workflow — End-to-End Process Flow

## Complete Workflow

```
┌──────────────────────────────────────────────────────────────────────────┐
│                                                                          │
│   PHASE 1: Ingest Prices                                                 │
│                                                                          │
│   Receive scheduled or manual trigger                                   │
│           ↓                                                              │
│   Fetch BTC and ETH prices from CoinGecko                                │
│           ↓                                                              │
│   Validate payload and normalize prices               ← [Auto]           │
│           ↓                                                              │
│   If price data is missing → retry or fail gracefully                    │
│   If price data is valid → continue to evaluation                        │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 2: Evaluate Alerts                                               │
│                                                                          │
│   Read yesterday’s snapshot rows from PostgreSQL                         │
│           ↓                                                              │
│   Compute percent move for BTC and ETH               ← [Auto]            │
│           ↓                                                              │
│   Compare move against 5% threshold                                     │
│           ↓                                                              │
│   If threshold exceeded → mark alert_triggered true                      │
│   If threshold not exceeded → mark alert_triggered false                 │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 3: Persist Results                                               │
│                                                                          │
│   Upsert snapshot rows into `result_price_snapshots`                     │
│           ↓                                                              │
│   Upsert alert rows into `result_price_alerts`          ← [Auto]         │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 4: Notify                                                        │
│                                                                          │
│   If alert_triggered = true, build Telegram message                      │
│           ↓                                                              │
│   Send Telegram notification for the triggered asset     ← [Auto]        │
│                                                                          │
└──────────────────────────────────────────────────────────────────────────┘
```

## Exception Handling

| Exception                        | Agent Action                          | Escalation           |
|----------------------------------|---------------------------------------|----------------------|
| CoinGecko unavailable | Retry later and mark the run incomplete | Log for operator review |
| Yesterday’s snapshot missing | Use zero-safe comparison and skip alerting | None |
| Telegram send fails | Persist alert decision with `telegram_sent=false` | Retry on next run |
