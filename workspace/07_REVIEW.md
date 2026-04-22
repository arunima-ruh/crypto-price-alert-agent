# Review — Final Summary Before Deployment

## Agent Card

| Field              | Value                          |
|--------------------|--------------------------------|
| **Name**           | {meta['avatar']} {meta['agent_name']} |
| **ID**             | `{meta['agent_id']}` |
| **Version**        | 1.0 |
| **Scope**          | {req['summary']} |
| **Tone**           | {meta['tone']} |
| **Model**          | OpenAI Codex GPT-5.4 Mini |
| **Token Budget**   | TBD |

---

## Rules Summary

| Type               | Count                    |
|--------------------|--------------------------|
| Custom Rules       | 5 |
| Inherited Org Rules| 3 |
| **Total**          | **8** |

---

## Skills Summary

| Skill                     | Mode         |
|---------------------------|--------------|
| Data Writer          | 🟢 Auto |
| Result Query          | 🟢 Auto |
| GitHub Action Sync          | 🟢 Auto |
| Crypto Price Fetcher          | 🟢 Auto |
| Crypto Alert Evaluator          | 🟢 Auto |
| Telegram Notifier          | 🟢 Auto |

| Mode     | Count              |
|----------|--------------------|
| 🔴 HiTL | 0 |
| 🟢 Auto | 6 |
| **Total**| **6**|

---

## Triggers Summary

| Trigger                    | Type       | Schedule              |
|----------------------------|------------|-----------------------|
| On User Message | Conversational | Always on |
| Daily Crypto Check | Scheduled | Daily at 09:00 IST |

---

## Access Summary

| Field                  | Value                          |
|------------------------|--------------------------------|
| **Teams**              | Crypto watchers and traders |
| **Approver (default)** | None |
| **Approver (elevated)**| None |
| **Approval SLA**       | N/A |

---

## ⚠️ Deployment Warnings

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  ⚠️  0 skills require Human-in-the-Loop        │
│                                                             │
│     • None  → None                   │
│                                                             │
│  ⚠️  0 webhook endpoints will be generated  │
│                                                             │
│     • None (None)                 │
│                                                             │
│  ⚠️  Heartbeat monitor will check 0 sources  │
│                                                             │
│     • None                                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Deployment Actions

| Action                                  | Status    |
|-----------------------------------------|-----------|
| [← Edit] Go back and modify any step   | Available |
| [🚀 Create Agent] Deploy and activate   | Ready     |

---

## Post-Deployment Checklist

- [ ] Confirm `PG_CONNECTION_STRING` is set
- [ ] Verify Telegram credentials and routing are configured
- [ ] Confirm CoinGecko access works from the runtime environment
- [ ] Run one manual workflow test
- [ ] Check that result tables are writing successfully
