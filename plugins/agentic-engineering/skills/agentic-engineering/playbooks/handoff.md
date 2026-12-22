# คู่มือส่งมอบ (handoff manual)

**Every mid- and full-level code-changing task must end with a handoff manual as a `.md` file in the repo.** The user turns it into the real handoff document, so write it so someone not in the chat can install, use, maintain, and trace it. Do it after `playbooks/delivery.md` and before reporting done. A task without its manual isn't done.

| Task | What to do | File |
| --- | --- | --- |
| Went through kickoff (feature, large task, long-running, prototype for real use) | Full version | `docs/handoff/<ชื่องาน>.md`, same name as the requirements file |
| Mid level without kickoff (bug fix, refactor, performance) | Changed part already has a manual: update affected sections in it and add a row to its version history. None yet: add one entry (date, symptom or goal, cause, what changed, how verified, how to roll back) | The existing manual, or a single `docs/handoff/CHANGELOG.md`; don't create a new file each time |
| Light level | Skip; if the changed part already has a manual, add one row to its "ประวัติเวอร์ชัน" | — |
| Read-only task | Skip | — |

If the user says "ไม่ต้องทำคู่มือ" for that task, skip it. Multi-phase work: update the same file and add a version-history row; no new file per phase.

## เขียนแบบประหยัดโควตา

Build the manual from evidence you already have. **Never reread the whole repo to write it.**

1. Gather in one turn: requirements file (if any), `git log --oneline <base>..HEAD`, `git diff --stat <base>..HEAD`, decision log or `docs/progress.md` (if any), `.env.example` / config files the diff touches, and test/build output already run in the session (section 8 writes those result lines out itself; never re-run tests just to fill it).
2. Parts needing code (system structure, env vars): targeted grep only.
3. Install and run commands in the manual must have actually passed in this session. If not yet, run once. If they can't be run (e.g. real deploy), label *ยังไม่ได้รัน*.
4. Large task with context near full: dispatch `scout` to summarize git log and diff stat instead of reading yourself.

## กฎการเขียน

- Plain Thai; technical terms get English in parentheses on first use. Write for people outside the team.
- Pure Markdown: numbered headings, plain tables, no HTML, no emoji in headings, so it converts cleanly to Word/PDF.
- Every important claim is labeled *รันแล้ว*, *อนุมาน*, or *ยังไม่ได้รัน*. Never write anything not actually seen in the session.
- **No secrets** (API keys, passwords, tokens, personal data): only variable names and where to get the value.
- Reference other files by path instead of copying content (requirements, ADR, decision log).
- Use the same terms as the requirements file and the real screens.

## แม่แบบ

```markdown
# คู่มือส่งมอบ: <ชื่องาน>

| รายการ | ค่า |
| --- | --- |
| เวอร์ชัน | <เช่น 1.0 หรือ tag> |
| วันที่ส่งมอบ | <YYYY-MM-DD> |
| branch / commit | <branch> @ <sha สั้น> |
| รีไควร์เมนต์ | docs/requirements/<ชื่อ>.md |
| สถานะ | พร้อมใช้ / พร้อมใช้แต่มีข้อจำกัด / ยังไม่พร้อม (ดูหัวข้อ 9) |

## 1. สรุปสิ่งที่ส่งมอบ
ย่อหน้าเดียวจากมุมผู้ใช้ปลายทาง: ตอนนี้ทำอะไรได้ที่เมื่อก่อนทำไม่ได้

## 2. ตารางตรวจย้อนรีไควร์เมนต์ (traceability)
| รหัส | รีไควร์เมนต์ | ทำที่ไหน | ตรวจยังไง | ผล |
| --- | --- | --- | --- | --- |
| REQ-1 | | <โมดูล หรือ file> | <คำสั่ง / ขั้นที่กด> | ผ่าน (รันแล้ว) |

## 3. การเปลี่ยนจากรีไควร์เมนต์เดิม
| CR | เปลี่ยนอะไร | เพราะอะไร | อนุมัติโดย |
| --- | --- | --- | --- |
ไม่มีให้เขียน "ไม่มี"

## 4. ความต้องการของระบบและการติดตั้ง
- สิ่งที่ต้องมีก่อน: <runtime + เวอร์ชัน, ฐานข้อมูล, บัญชีบริการภายนอก>
- ขั้นติดตั้ง (คำสั่งคัดลอกไปรันได้):
- ตัวแปรสภาพแวดล้อม:

| ชื่อ | ใช้ทำอะไร | ตัวอย่าง | ความลับ? | เอาค่ามาจากไหน |
| --- | --- | --- | --- | --- |

## 5. การรันและการนำขึ้นระบบ (deploy)
คำสั่งรันในเครื่อง, คำสั่ง build, ขั้น deploy (ถ้ามี) และวิธีเช็กว่าขึ้นแล้วทำงาน

## 6. คู่มือการใช้งาน
ทีละงานที่ผู้ใช้ทำ (ตาม user story): ขั้น 1, 2, 3 ... สิ่งที่ควรเห็น
ข้อความผิดพลาดที่อาจเจอ → แปลว่าอะไร → แก้ยังไง

## 7. โครงสร้างระบบสำหรับผู้ดูแล
- ภาพรวม: ส่วนหลักและข้อมูลไหลยังไง (ข้อความหรือ ASCII diagram)
- ไฟล์/โมดูลสำคัญ: path → หน้าที่หนึ่งบรรทัด
- ข้อมูลและ schema ที่เปลี่ยน, migration และลำดับการรัน
- จุดที่ต้องระวังเวลาแก้ต่อ

## 8. การทดสอบ
- คำสั่งรัน test ทั้งหมด:
- ผลล่าสุด: <บรรทัดสรุปจริง เช่น 42 passed>
- ตรวจบนหน้าจอ/API จริงแล้ว: <...>
- ยังไม่ได้ทดสอบ: <...>

## 9. ข้อจำกัด ความเสี่ยง และหนี้เทคนิค
สิ่งที่ยังไม่ทำ (อ้าง "ไม่ทำรอบนี้"), สมมติฐานที่ยังรอยืนยัน, จุดเปราะ

## 10. การย้อนกลับ (rollback)
ย้อนโค้ด ย้อน migration ปิด feature flag ข้อมูลที่ย้อนไม่ได้ต้องบอกชัด

## 11. สิ่งที่ผู้ใช้ต้องทำเอง
ขั้นที่ agent ทำแทนไม่ได้: สมัครบัญชี ตั้งค่า secret ใน CI ชี้ DNS กดอนุมัติ deploy จ่ายเงิน แต่ละขั้นบอก URL หรือเมนูที่ต้องเข้า สิ่งที่ต้องคัดลอก และใส่ค่าไว้ที่ไหน

## 12. การตัดสินใจสำคัญ
| เรื่อง | เลือกอะไร | ใครตัดสิน | เหตุผล / อ้างอิง |
| --- | --- | --- | --- |

## 13. งานถัดไปที่แนะนำ
งานต่อยอด, หนี้ที่ควรใช้คืน และข้อเสนอเพิ่มใน `CLAUDE.md` (ความผิดพลาดที่เกิดซ้ำในงานนี้ จะได้ไม่เกิดอีก)

## ภาคผนวก ก. รายการ commit
<git log --oneline>

## ภาคผนวก ข. ประวัติเวอร์ชัน
| เวอร์ชัน | วันที่ | เปลี่ยนอะไร |
| --- | --- | --- |
```

## ปิดงาน

1. Set the requirements file status to "ส่งมอบแล้ว".
2. Commit the manual separately: title `docs(handoff): <task name in English>`, one-line Thai body stating what the manual is for (`playbooks/delivery.md`).
3. The done report states the manual's path. If the environment has a tool for sending files to the user, send the manual file too.
4. Before committing, check the manual text you just wrote (don't reread the file): every REQ is in section 2, no secrets, commands in sections 4–5 match what was actually run.
