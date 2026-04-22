# Step 5 of 5 — Access

## User Access

| Field              | Value                          |
|--------------------|------------------------------------|
| **Access Type**    | Read and alert automation for crypto watchers and traders |

### Authorized Teams

| Team               | Access Level | Members (approx) |
|--------------------|-------------|-------------------|
| Crypto watchers and traders | Read / request alerts | TBD |

### Restricted From

| Team / Role          | Reason                          |
|----------------------|---------------------------------|
| Unapproved operators | No direct access to database writes or Telegram sends |
| External users | The agent is scoped to the configured workspace only |

---

## HiTL Approvers

| Skill                | Action                         | Approver             | Fallback Approver    |
|----------------------|--------------------------------|----------------------|----------------------|
| None | None | None | None |

### Approval Thresholds

| Amount Range              | Approver Required       |
|---------------------------|-------------------------|
| Below 5%     | None |
| 5% – 10% | None |
| Above 10%     | None |

### Approval SLA

| Priority   | Max Response Time     |
|------------|-----------------------|
| Normal     | N/A |
| High       | N/A |
| Critical   | N/A |

If approver does not respond within SLA → auto-escalate to fallback approver.

---

## Model Configuration

| Field                | Value                          |
|----------------------|--------------------------------|
| **Primary Model**    | OpenAI Codex GPT-5.4 Mini |
| **Fallback Model**   | OpenAI Codex GPT-5.4 Mini |
| **Reason**           | Lightweight daily automation with deterministic outputs |

### Model Routing (if Auto mode were selected)

| Task Type                        | Recommended Model  |
|----------------------------------|--------------------|
| Drafting workspace prose         | OpenAI Codex GPT-5.4 Mini |
| Alert decision explanation       | OpenAI Codex GPT-5.4 Mini |

---

## Token Budget

| Field                  | Value                  |
|------------------------|------------------------|
| **Monthly Budget**     | TBD |
| **Alert Threshold**    | 80% |
| **Auto-Pause on Limit**| Yes |

## Security & Permissions

| Permission                         | Allowed    |
|------------------------------------|------------|
| Read agent workspace files         | ✅ |
| Write snapshots and alert rows     | ✅ |
| Send Telegram notifications        | ✅ |
