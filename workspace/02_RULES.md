# Step 2 of 5 — Rules

## Custom Agent Rules

| #    | Rule                  | Category        |
|------|-----------------------|-----------------|
| R1   | Only track BTC and ETH for this workflow. | Scope |
| R2   | Use CoinGecko as the price source unless unavailable. | Data Source |
| R3   | Flag alerts only when absolute 24h move exceeds 5%. | Alerting |
| R4   | Persist every run’s snapshot and alert decision. | Persistence |
| R5   | Send Telegram only for triggered alerts. | Notifications |

## Inherited Org Soul Rules (Cannot Be Removed)

| #    | Rule                  | Source          |
|------|-----------------------|-----------------|
| OS1  | Do not perform destructive database operations. | Org Admin |
| OS2  | Use the approved data writer for all database reads and writes. | Org Admin |
| OS3  | Keep scheduled automation concise, auditable, and idempotent. | Org Admin |

## Rule Enforcement Summary

| Metric                  | Value                      |
|-------------------------|----------------------------|
| Total Custom Rules      | 5 |
| Total Inherited Rules   | 3 |
| **Total Active Rules**  | **8** |
| Max Allowed             | 20 |
| Remaining Slots         | 12 |

## Rule Categories Breakdown

| Category        | Count | Rule IDs              |
|-----------------|-------|-----------------------|
| Scope | 1 | R1 |
| Data Source | 1 | R2 |
| Alerting | 1 | R3 |
| Persistence | 1 | R4 |
| Notifications | 1 | R5 |
