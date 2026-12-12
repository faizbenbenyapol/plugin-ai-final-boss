#!/usr/bin/env bash
# สร้างโครงปลั๊กอินใหม่ใต้ plugins/ และเพิ่มรายการใน .claude-plugin/marketplace.json
# รับ: $1 = ชื่อปลั๊กอิน (kebab-case), $2 = คำอธิบายหนึ่งบรรทัด
# ได้: plugins/<ชื่อ>/ ที่มี plugin.json (0.1.0), skills/<ชื่อ>/SKILL.md, README.md และ CHANGELOG.md
set -euo pipefail

name=${1:?ใช้: scripts/new-plugin.sh <ชื่อ> "<คำอธิบาย>"}
desc=${2:?ใช้: scripts/new-plugin.sh <ชื่อ> "<คำอธิบาย>"}
[[ $name =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "ชื่อต้องเป็นตัวพิมพ์เล็ก ตัวเลข และ - เท่านั้น" >&2; exit 1; }
root=$(cd "$(dirname "$0")/.." && pwd)
dir="$root/plugins/$name"
[ -e "$dir" ] && { echo "มี $dir อยู่แล้ว" >&2; exit 1; }
repo=https://github.com/faizbenbenyapol/plugin-ai-final-boss

mkdir -p "$dir/.claude-plugin" "$dir/skills/$name"
jq -n --arg n "$name" --arg d "$desc" --arg r "$repo" '{
  name: $n, version: "0.1.0", description: $d,
  author: { name: "faizbenbenyapol", url: "https://github.com/faizbenbenyapol" },
  homepage: ($r + "/tree/main/plugins/" + $n), repository: $r, license: "MIT", keywords: []
}' > "$dir/.claude-plugin/plugin.json"

cat > "$dir/skills/$name/SKILL.md" <<SKILL
---
name: $name
description: $desc
---

# $name

เขียนขั้นตอนของสกิลที่นี่
SKILL

cat > "$dir/README.md" <<README
# $name

$desc

## ติดตั้ง

\`\`\`bash
claude plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
claude plugin install $name@ai-final-boss
\`\`\`
README

printf '# Changelog\n\n## 0.1.0\n\n- เวอร์ชันแรก\n' > "$dir/CHANGELOG.md"

tmp=$(mktemp)
jq --arg n "$name" --arg d "$desc" '.plugins += [{ name: $n, source: ("./plugins/" + $n), description: $d }]' \
  "$root/.claude-plugin/marketplace.json" > "$tmp" && mv "$tmp" "$root/.claude-plugin/marketplace.json"

echo "สร้าง plugins/$name แล้ว ขั้นต่อไป: เขียนสกิล แก้ README และรัน scripts/check.sh"
