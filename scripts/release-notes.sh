#!/usr/bin/env bash
# พิมพ์โน้ตของปลั๊กอินหนึ่งตัวที่เวอร์ชันหนึ่ง
# รับ: $1 = ชื่อปลั๊กอิน (ชื่อโฟลเดอร์ใต้ plugins/), $2 = เวอร์ชัน เช่น 1.2.0
# หาโน้ตจาก plugins/<ชื่อ>/CHANGELOG.md หัวข้อ "## X.Y.Z" ก่อน ถ้าไม่มีไฟล์นั้น ใช้ README.md หัวข้อ "### X.Y.Z"
# คืน: เนื้อหาใต้หัวข้อนั้นจนถึงหัวข้อถัดไป ทาง stdout, exit 1 ถ้าไม่มีหรือว่าง
set -euo pipefail

plugin=${1:?ใช้: scripts/release-notes.sh <ปลั๊กอิน> <เวอร์ชัน>}
version=${2:?ใช้: scripts/release-notes.sh <ปลั๊กอิน> <เวอร์ชัน>}
dir="$(cd "$(dirname "$0")/.." && pwd)/plugins/$plugin"

if [ -f "$dir/CHANGELOG.md" ]; then
  file="$dir/CHANGELOG.md"; level="##"
else
  file="$dir/README.md"; level="###"
fi

# หัวข้ออาจมีวันที่ต่อท้าย เช่น "## 1.1.0 — 2026-12-09"
notes=$(awk -v h="$level $version" '
  !on && ($0 == h || index($0, h " ") == 1) { on = 1; next }
  on && /^##/ { exit }
  on { print }
' "$file")

notes=$(printf '%s\n' "$notes" | sed -e '/./,$!d' | tac | sed -e '/./,$!d' | tac)
if [ -z "$notes" ]; then
  echo "ไม่พบโน้ตของ $plugin $version ใน $file ต้องมีหัวข้อ '$level $version'" >&2
  exit 1
fi
printf '%s\n' "$notes"
