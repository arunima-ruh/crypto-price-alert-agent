---
name: crypto-alert-evaluator
version: 1.0.0
description: "Compares current prices against yesterday's snapshot, calculates percent move, writes results, and determines whether Telegram alerts should fire"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3, data_writer.py]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID, RUN_ID]
    primaryEnv: PG_CONNECTION_STRING
---

# Crypto Alert Evaluator

## I/O Contract

- **Input:** `/tmp/crypto-price-fetcher_${RUN_ID}.json`
- **Output:** `/tmp/crypto-alert-evaluator_${RUN_ID}.json`
- **DB Write:** `result_price_alerts` via `scripts/data_writer.py` (conflict: alert_date,asset_symbol)

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
