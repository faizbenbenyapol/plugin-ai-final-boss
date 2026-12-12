#!/usr/bin/env bash
# ใส่ tag ของเวอร์ชันเก่าใน .github/backfill.txt ที่ยังไม่มีบน GitHub
# ใช้เมื่อ workflow backfill สร้าง tag เองไม่ได้ (tag ที่ชี้ไป commit ซึ่งมีไฟล์ workflow ของ repo เดิม
# ต้อง push ด้วยบัญชีเจ้าของ repo) รันจาก clone ของ repo นี้บนเครื่องที่ login GitHub ไว้
# push แล้ว workflow backfill จะออก release ของ tag นั้นให้เอง
set -euo pipefail
cd "$(dirname "$0")/.."
git fetch -q origin main --tags
while read -r plugin version commit; do
  case "$plugin" in ''|'#'*) continue ;; esac
  tag="$plugin-v$version"
  if git ls-remote --exit-code --tags origin "refs/tags/$tag" >/dev/null; then continue; fi
  git tag -f -a "$tag" "$commit" -m "$plugin $version"
  git push origin "refs/tags/$tag"
done < .github/backfill.txt
echo "ครบแล้ว"
