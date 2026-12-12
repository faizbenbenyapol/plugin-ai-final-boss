#!/usr/bin/env bash
# กฎเฉพาะของ agentic-engineering (scripts/check.sh ที่รากของ repo เรียกไฟล์นี้)
#   1. หัวของ SKILL.md ต้องมี "(vX.Y" ตรงกับ version
#   2. skills/agentic-engineering/references/agents.md ต้องตรงกับ agents/*.md
set -euo pipefail
dir=$(cd "$(dirname "$0")/.." && pwd)
cd "$dir"
fail=0
version=$(jq -r .version .claude-plugin/plugin.json)
short=${version%.*}
grep -q "(v$short " skills/agentic-engineering/SKILL.md || { echo "FAIL  หัวของ skills/agentic-engineering/SKILL.md ต้องมี '(v$short '"; fail=1; }
scripts/sync-agents.sh --check >/dev/null 2>&1 || { echo "FAIL  รัน plugins/agentic-engineering/scripts/sync-agents.sh แล้ว commit references/agents.md"; fail=1; }
exit $fail
