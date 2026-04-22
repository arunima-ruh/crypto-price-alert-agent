#!/usr/bin/env bash
# Auto-generated script for crypto-alert-evaluator
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="crypto-alert-evaluator"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/crypto-price-fetcher_${RUN_ID}.json"
OUTPUT_FILE="/tmp/crypto-alert-evaluator_${RUN_ID}.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
# Body pre-authored by the Scripter agent. See .pipeline/skill-logic.json.
# Read upstream JSON, compare today vs yesterday prices, write alert decisions, then persist them
python3 - "$INPUT_FILE" "$OUTPUT_FILE" "$PG_CONNECTION_STRING" <<'PY'
import json, os, sys, datetime
from decimal import Decimal, ROUND_HALF_UP

inp, out, pg_conn = sys.argv[1], sys.argv[2], sys.argv[3]
# Implement transform_rules: read the current price payload from upstream, look up yesterday's snapshot rows in PostgreSQL,
# compute percent_move for BTC and ETH, flag an alert when abs(percent_move) > 5, and prepare both snapshot and alert records.
# This pre-authored script expects the upstream step to provide current_prices and previous_prices in JSON.
with open(inp) as f:
    payload = json.load(f)

run_id = payload.get('run_id', '')
current_prices = payload.get('current_prices', {})
previous_prices = payload.get('previous_prices', {})
source = payload.get('source', 'CoinGecko')
alert_date = payload.get('alert_date') or datetime.date.today().isoformat()

assets = []
for symbol in ('BTC', 'ETH'):
    current = Decimal(str(current_prices.get(symbol, {}).get('price_usd', 0)))
    previous = Decimal(str(previous_prices.get(symbol, {}).get('price_usd', 0)))
    if previous == 0:
        percent_move = Decimal('0')
    else:
        percent_move = ((current - previous) / previous) * Decimal('100')
    percent_move = percent_move.quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)
    alert_triggered = abs(percent_move) > Decimal('5')
    message_text = (
        f"{symbol} moved {percent_move}% from ${previous:.2f} to ${current:.2f} on {alert_date}."
        if alert_triggered else
        f"{symbol} moved {percent_move}% from ${previous:.2f} to ${current:.2f}; below alert threshold."
    )
    assets.append({
        'asset_symbol': symbol,
        'current_price_usd': float(current),
        'previous_price_usd': float(previous),
        'percent_move': float(percent_move),
        'alert_triggered': bool(alert_triggered),
        'telegram_sent': False,
        'message_text': message_text,
    })

with open(out, 'w') as f:
    json.dump({'run_id': run_id, 'alert_date': alert_date, 'source': source, 'assets': assets}, f, indent=2)
print(f'Transformed {len(assets)} assets and prepared alert decisions')
PY

# Persist to result_price_alerts via the bundled data_writer.py
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_price_alerts \
  --conflict "alert_date,asset_symbol" \
  --run-id "${RUN_ID}" \
  --records "$(cat $OUTPUT_FILE)"


# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: crypto-alert-evaluator complete"
