#!/usr/bin/env bash
# กฎเฉพาะของปลั๊กอินนี้ (scripts/check.sh ที่รากของ repo เรียกไฟล์นี้)
#   hook ตอนเริ่มเซสชันต้องจบด้วย exit 0 ทั้งในและนอก git repo เพื่อไม่ให้เซสชันสะดุด
set -euo pipefail
dir=$(cd "$(dirname "$0")/.." && pwd)
if (cd "$dir" && OBSIDIAN_VAULT=/nonexistent bash hooks/session-start.sh >/dev/null) && (cd / && bash "$dir/hooks/session-start.sh" >/dev/null); then
  exit 0
fi
echo "FAIL  hooks/session-start.sh ต้องจบด้วย exit 0 เสมอ"
exit 1
