#!/usr/bin/env bash
# zip ปลั๊กอินหนึ่งตัวเป็นไฟล์ .plugin ที่แอป Claude เปิดติดตั้งได้
# รับ: $1 = ชื่อปลั๊กอิน (ชื่อโฟลเดอร์ใต้ plugins/), $2 = path ไฟล์ปลายทาง (ไม่ใส่ใช้ dist/<ชื่อ>-v<เวอร์ชัน>.plugin)
# ไม่ใส่ไฟล์ของคนดูแล repo: scripts/ docs/ CLAUDE.md .gitignore
# คืน: path ของไฟล์ที่สร้าง ทาง stdout
set -euo pipefail

plugin=${1:?ใช้: scripts/build-plugin.sh <ปลั๊กอิน> [ไฟล์ปลายทาง]}
root=$(cd "$(dirname "$0")/.." && pwd)
dir="$root/plugins/$plugin"
[ -f "$dir/.claude-plugin/plugin.json" ] || { echo "ไม่พบ $dir/.claude-plugin/plugin.json" >&2; exit 1; }
version=$(jq -r .version "$dir/.claude-plugin/plugin.json")
out=${2:-"$root/dist/$plugin-v$version.plugin"}

mkdir -p "$(dirname "$out")"
out=$(cd "$(dirname "$out")" && pwd)/$(basename "$out")
rm -f "$out"
cd "$dir"
zip -qr "$out" . -x "scripts/*" "docs/*" "CLAUDE.md" ".gitignore" "*.DS_Store" "dist/*" "node_modules/*"
echo "$out"
