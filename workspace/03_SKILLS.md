# Step 3 of 5 — Skills

## Plain English Description (Input)

```
Daily BTC and ETH price monitoring with snapshot comparison, 5% threshold alerting, database persistence, and Telegram notifications.
```

## Added Skills

| #    | Skill ID          | Skill Name           | Mode   | Risk Level | Description                |
|------|-------------------|----------------------|--------|------------|----------------------------|
| S1   | `data-writer`  | Data Writer | Auto | Medium | Handles all database operations via the bundled safety-checked writer |
| S2   | `result-query`  | Result Query | Auto | Low | Reads stored result rows for inspection and follow-up checks |
| S3   | `github-action`  | GitHub Action Sync | Auto | Medium | Keeps the generated agent deployable and GitHub-synced |
| S4   | `crypto-price-fetcher`  | Crypto Price Fetcher | Auto | Low | Fetches BTC and ETH prices from CoinGecko using the native WebFetch tool |
| S5   | `crypto-alert-evaluator`  | Crypto Alert Evaluator | Auto | Medium | Compares current prices against yesterday's snapshot, calculates percent move, writes results, and determines whether Telegram alerts should fire |
| S6   | `telegram-notifier`  | Telegram Notifier | Auto | High | Sends alert messages using the native message tool |

## Execution Mode Summary

| Mode  | Count          | Skill IDs                  |
|-------|----------------|----------------------------|
| HiTL  | 0 | None |
| Auto  | 6 | `data-writer`, `result-query`, `github-action`, `crypto-price-fetcher`, `crypto-alert-evaluator`, `telegram-notifier` |

## HiTL Skills — Approval Details

| Skill ID          | Action Requiring Approval        | Approver              |
|-------------------|----------------------------------|-----------------------|
| None | None | None |

## Skill Dependencies (Execution Order)

```
data-writer
    ↓
crypto-price-fetcher
    ↓
crypto-alert-evaluator
    ↓
telegram-notifier
```

## Skills Not Found in Library — Custom Built

| Skill ID              | Reason for Custom Build                |
|-----------------------|----------------------------------------|
| `crypto-price-fetcher` | Native WebFetch access to CoinGecko prices is specific to this workflow. |
| `crypto-alert-evaluator` | Requires custom comparison logic against yesterday’s snapshots and alert persistence. |

## ClawHub Skills Considered but Not Added

| Skill Name        | Relevance | Reason Not Added                    |
|-------------------|-----------|-------------------------------------|
| None — all suggestions accepted | N/A | N/A |
