#!/usr/bin/env bash
# เตรียมไฟล์ .plugin และโน้ตของเวอร์ชันเก่า จาก commit ที่ออกเวอร์ชันนั้นใน repo เดิมของปลั๊กอิน
# (ก่อนย้ายเข้า repo นี้ ปลั๊กอินอยู่ที่รากของ repo ตัวเอง commit พวกนั้นอยู่ในประวัติของ repo นี้)
# รับ: $1 = ชื่อปลั๊กอินปัจจุบัน, $2 = เวอร์ชัน, $3 = commit
# ได้: dist/<ปลั๊กอิน>-v<เวอร์ชัน>.plugin และ dist/notes-<ปลั๊กอิน>-<เวอร์ชัน>.md
set -euo pipefail

plugin=${1:?}; version=${2:?}; commit=${3:?}
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git -C "$root" archive "$commit" | tar -x -C "$tmp"

got=$(jq -r .version "$tmp/.claude-plugin/plugin.json")
[ "$got" = "$version" ] || { echo "commit $commit เป็นเวอร์ชัน $got ไม่ใช่ $version" >&2; exit 1; }

if [ -f "$tmp/CHANGELOG.md" ]; then file="$tmp/CHANGELOG.md"; level="##"; else file="$tmp/README.md"; level="###"; fi
notes=$(awk -v h="$level $version" '
  !on && ($0 == h || index($0, h " ") == 1) { on = 1; next }
  on && /^##/ { exit }
  on { print }
' "$file" | sed -e '/./,$!d')
[ -n "$notes" ] || notes="ดูรายละเอียดใน README ของปลั๊กอิน"

mkdir -p "$root/dist"
{
  printf '%s\n\n' "$notes"
  printf -- '---\n\nเวอร์ชันนี้ออกก่อนย้ายเข้า plugin-ai-final-boss ไฟล์ `.plugin` ด้านล่าง build จาก commit เดิมของเวอร์ชันนี้\n'
} > "$root/dist/notes-$plugin-$version.md"

out="$root/dist/$plugin-v$version.plugin"
rm -f "$out"
(cd "$tmp" && rm -f .claude-plugin/marketplace.json && zip -qr "$out" . -x ".github/*" "scripts/*" "docs/*" "CLAUDE.md" ".gitignore" "*.DS_Store")
echo "$out"
