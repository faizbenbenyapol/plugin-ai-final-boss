# แม่แบบสมุดบทเรียน

Storage rules:
- Create `.learning/` when the first concept needs recording, add it to `.git/info/exclude`, and tell the user in one line.
- In the cloud, `.learning/` is lost when the VM is reclaimed unless committed; the first time you create it, say they can type "เก็บบันทึก".
- Update only changed rows. Advance status only with evidence of understanding. Move concepts that reach "คล่อง" to the profile.
- Never store secrets in the notebook.

## `~/.claude/learning/profile.md`

In the cloud (`CLAUDE_CODE_REMOTE=true`), store it at `.learning/profile.md` instead. Create it the first time by inferring from what the user says (e.g. "รู้เบสิกแล้ว"), then adjust as evidence accrues. Never ask a questionnaire to fill it in.

```markdown
# โปรไฟล์ผู้เรียน

- ระดับ: รู้พื้นฐาน (ตัวแปร ฟังก์ชัน เงื่อนไข loop ใช้ git เบื้องต้นได้)
- stack ที่ใช้บ่อย: <ภาษา, framework ที่เห็นในงานจริง>
- ความลึกที่ชอบ: ปกติ        # สั้น | ปกติ (แผนที่งาน + สอนระหว่างทาง + ทำอะไรไปบ้าง) | ละเอียด
- โหมด: เปิด                 # เปิด | ปิด
- ระดับการถาม: ถามละเอียด     # ถามละเอียด | ตัดสินใจเองได้
- ภาษา: ไทย ศัพท์เทคนิคทับศัพท์ได้

## คล่องแล้ว (ไม่ต้องสอนซ้ำ)
- <แนวคิด> (ยืนยันเมื่อ <วันที่> จาก <โปรเจกต์>: <หลักฐาน เช่น เขียน TODO(human) เองผ่าน test>)

## หมายเหตุ
- <สิ่งที่ช่วยให้เข้าใจ เช่น "ชอบตัวอย่างค่าจริงไหลผ่านโค้ดมากกว่าแผนภาพ">
```

## `.learning/concepts.md`

```markdown
# แนวคิดในโปรเจกต์นี้

| แนวคิด | ความหมายสั้น | เจอที่ | ครั้งแรก | สถานะ | หลักฐานล่าสุด |
| --- | --- | --- | --- | --- | --- |
| debounce | รอให้ผู้ใช้หยุดพิมพ์สักพักก่อนค่อยทำงาน แทนทำทุกครั้งที่กดปุ่ม | `search/input.ts:14` | 2026-10-30 | เพิ่งเจอ | อธิบายตอนแก้ช่องค้นหายิง API รัว |
| state machine | เก็บสถานะเป็นค่าเดียวที่เปลี่ยนตามกฎ แทน boolean หลายตัว | `order/state.ts:10` | 2026-10-30 | เริ่มเข้าใจ | ตอบ "ทดสอบฉัน" ข้อ 2 ถูก |
```

Statuses: `เพิ่งเจอ` (we explained it) → `เริ่มเข้าใจ` (they answered correctly or explained it back) → `คล่อง` (they wrote or changed code using it themselves). Advance only with evidence.

## `.learning/journal.md`

Use only when the user says "จดบันทึก" or deep-teaching mode is on.

Append to the end of the file, one section per task:

```markdown
## 2026-10-30 แก้ช่องค้นหายิง API ทุกครั้งที่กดปุ่ม

- เป้าหมาย: ค้นหาลื่นขึ้น และไม่โดน rate limit ของ API
- ต้นเหตุ: `onChange` เรียก `fetchResults` ตรง ๆ ทุกตัวอักษร (`search/input.ts:14`)
- แนวคิดที่เจอ: debounce, การยกเลิก request เก่า (AbortController)
- เส้นทางอ่านโค้ด: `search/input.ts` → `search/api.ts` → `search/input.test.ts`
- คำถามที่ยังค้าง: ควรรอกี่ ms ถึงจะพอดี
- อ่านต่อได้: ความต่างระหว่าง debounce กับ throttle
```
