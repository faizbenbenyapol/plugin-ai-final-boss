#!/usr/bin/env bash
# ตรวจกฎของ repo ก่อน merge (CI รันทุก PR และรันเองในเครื่องได้)
# รับ: $1 = ref ที่จะเทียบ เช่น origin/main (ไม่ใส่ใช้ origin/main)
# กฎของทุกปลั๊กอินใต้ plugins/:
#   1. มี .claude-plugin/plugin.json และ name ตรงกับชื่อโฟลเดอร์
#   2. version เป็นรูป X.Y.Z
#   3. มีรายการใน .claude-plugin/marketplace.json ที่ชื่อตรงกัน และ source เป็น ./plugins/<ชื่อ>
#   4. แก้ไฟล์ที่ปลั๊กอินใช้ตอนทำงาน ต้องขยับ version ให้มากกว่าของ ref
#   5. เวอร์ชันปัจจุบันมีโน้ต (CHANGELOG.md "## X.Y.Z" หรือ README.md "### X.Y.Z")
#   6. เวอร์ชันใหม่ต้องยังไม่มี tag <ชื่อ>-vX.Y.Z
#   7. ถ้าปลั๊กอินมี scripts/check.sh ของตัวเอง ต้องผ่านด้วย
# และทุกรายการใน marketplace.json ต้องมีโฟลเดอร์จริง
# คืน: exit 0 เมื่อผ่านทุกข้อ, exit 1 พร้อมรายการข้อที่ไม่ผ่าน
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
base=${1:-origin/main}
cd "$root"
fail=0
bad() { echo "FAIL  $*"; fail=1; }
ok() { echo "ok    $*"; }
market=.claude-plugin/marketplace.json

jq -e . "$market" >/dev/null || { echo "FAIL  $market ไม่ใช่ JSON ที่ถูกต้อง"; exit 1; }

for dir in plugins/*/; do
  p=$(basename "$dir")
  manifest="$dir.claude-plugin/plugin.json"
  echo "== $p"
  if [ ! -f "$manifest" ]; then bad "$p: ไม่มี $manifest"; continue; fi

  name=$(jq -r .name "$manifest")
  [ "$name" = "$p" ] && ok "name ตรงกับโฟลเดอร์" || bad "$p: name ใน plugin.json คือ '$name' ต้องตรงกับชื่อโฟลเดอร์"

  version=$(jq -r .version "$manifest")
  [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] && ok "version $version" || bad "$p: version '$version' ต้องเป็นรูป X.Y.Z"

  src=$(jq -r --arg n "$p" '.plugins[] | select(.name == $n) | .source' "$market")
  [ "$src" = "./plugins/$p" ] && ok "อยู่ใน marketplace.json" || bad "$p: เพิ่มรายการ { \"name\": \"$p\", \"source\": \"./plugins/$p\" } ใน $market"

  base_version=$(git show "$base:$manifest" 2>/dev/null | jq -r .version 2>/dev/null || true)
  base_version=${base_version:-0.0.0}
  changed=$(git diff --name-only "$base"...HEAD -- "$dir" 2>/dev/null \
    | grep -vE "^plugins/$p/(README\.md|CHANGELOG\.md|CLAUDE\.md|\.gitignore|docs/|scripts/)" || true)
  newer=$(printf '%s\n%s\n' "$base_version" "$version" | sort -V | tail -1)
  if [ "$version" != "$base_version" ]; then
    [ "$newer" = "$version" ] && ok "ขยับเวอร์ชัน $base_version -> $version" || bad "$p: version $version ต่ำกว่า $base_version ของ $base"
    if git ls-remote --exit-code --tags origin "refs/tags/$p-v$version" >/dev/null 2>&1; then
      bad "$p: tag $p-v$version มีอยู่แล้ว ให้ใช้เลขใหม่"
    fi
  elif [ -n "$changed" ]; then
    bad "$p: แก้ไฟล์ปลั๊กอินแต่ยังเป็น $version ให้ขยับ version ใน $manifest ไฟล์ที่แก้:"
    printf '        %s\n' $changed
  else
    ok "ไม่ได้แก้ไฟล์ปลั๊กอิน"
  fi

  scripts/release-notes.sh "$p" "$version" >/dev/null 2>&1 && ok "มีโน้ตของ $version" \
    || bad "$p: เขียนโน้ตของ $version ใน CHANGELOG.md (## $version) หรือ README.md (### $version)"

  if [ -x "$dir/scripts/check.sh" ]; then
    "$dir/scripts/check.sh" && ok "scripts/check.sh ของ $p ผ่าน" || bad "$p: scripts/check.sh ของปลั๊กอินไม่ผ่าน"
  fi
done

echo "== marketplace"
for n in $(jq -r '.plugins[].name' "$market"); do
  [ -d "plugins/$n" ] || bad "marketplace.json มี $n แต่ไม่มีโฟลเดอร์ plugins/$n"
done
dups=$(jq -r '.plugins[].name' "$market" | sort | uniq -d)
[ -z "$dups" ] && ok "ไม่มีชื่อซ้ำ" || bad "ชื่อซ้ำใน marketplace.json: $dups"

exit $fail
