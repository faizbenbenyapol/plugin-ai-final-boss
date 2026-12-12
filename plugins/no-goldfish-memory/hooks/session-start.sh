#!/usr/bin/env bash
# บอก Claude ตอนเริ่มเซสชันว่าปลั๊กอินสมองกลางเปิดอยู่ และถ้า repo นี้มีโฟลเดอร์ใน vault แล้ว ให้ชี้ไปที่สถานะงานกับการบ้าน
# ไม่เขียนไฟล์ ไม่เรียกเครือข่าย พังตรงไหนก็จบเงียบ ๆ เพื่อไม่ให้เซสชันสะดุด

vault="${OBSIDIAN_VAULT:-$HOME/Obsidian/สมองกลาง}"

echo "[no-goldfish-memory] สมองกลาง Obsidian เปิดอยู่ (vault: $vault) หลังทำงานที่เปลี่ยนโค้ดเสร็จแต่ละขั้น ผู้ใช้ตัดสินใจในแชท ผู้ใช้ถามเรื่องระบบหรืองาน ผู้ใช้สั่งพักงาน/เซฟงาน งานหรือฟีเจอร์เสร็จ หรือผู้ใช้สั่ง \"สำรวจระบบ\" \"ซิงก์สมอง\": เรียก Skill obsidian-brain แล้วทำตาม คำถามและการขอให้ผู้ใช้ตัดสินใจคุยในแชทเสมอ vault มีไว้ให้ผู้ใช้อ่าน repo ของบริษัทที่ยังไม่ได้ถามนโยบาย ห้ามเขียน vault จนกว่าผู้ใช้ตอบ"

top=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
dir="$vault/$(basename "$top")"
start="$dir/00 เริ่มที่นี่.md"
[ -f "$start" ] || exit 0

echo "[no-goldfish-memory] repo นี้มีสมองกลางแล้วที่ \"$dir\" ก่อนเริ่มงานต่อ ให้อ่านหัวข้อ \"สถานะตอนนี้\" ใน \"00 เริ่มที่นี่.md\" และหัวข้อ \"เริ่มต่อตรงนี้\" ใน \"การบ้าน.md\" (อ่านเฉพาะช่วงนั้น)"
last=$(grep -m1 '^last_commit:' "$start" 2>/dev/null | awk '{print $2}')
head=$(git rev-parse --short HEAD 2>/dev/null)
if [ -n "$last" ] && [ -n "$head" ] && [ "${head#"$last"}" = "$head" ] && [ "${last#"$head"}" = "$last" ]; then
  echo "[no-goldfish-memory] สมองกลางซิงก์ล่าสุดที่ $last แต่ HEAD คือ $head ให้ซิงก์ก่อนเขียนโน้ตครั้งถัดไป"
fi
exit 0
