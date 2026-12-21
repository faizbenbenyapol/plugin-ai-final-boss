# บันทึกให้ผู้ใช้อ่าน (จุดเชื่อมกับสกิลสมองกลาง)

This skill already keeps work traces in the repo: requirements `docs/requirements/`, pause log `docs/progress.md`, handoff guides `docs/handoff/`. **Notes the user opens to follow the work** (system overview, features, status, homework, test results) belong to a separate skill the user turns on or off. This file only defines when to call it.

## เช็กครั้งเดียวต่อเซสชัน

Check the session's skill list for `obsidian-brain` (or older `no-goldfish-memory:obsidian-brain` / `obsidian-brain:obsidian-brain`).
- **Present:** call it per the table below and follow that skill fully, including vault location, writing rules, and asking about company policy.
- **Absent:** skip this whole file. Don't create any substitute notes, and don't mention Obsidian unless the user asks.
- **Team repo with its own doc store** (wiki, Confluence, Notion, team `docs/`): the team's wins. Write there only when the user says to, in the team's format.

## เรียกเมื่อไร (เมื่อมีสกิลสมองกลาง)

| Moment in this skill | Event sent to the brain skill |
| --- | --- |
| User confirmed requirements, or before the first file edit of medium-or-higher work | เริ่มงานใหม่ (send the requirements file path) |
| Slice verified, before sending "เสร็จขั้นที่ x/y" | ทำงานที่เปลี่ยนโค้ดเสร็จหนึ่งขั้น (send the real check results) |
| User decides, or approves a change request | ผู้ใช้ตัดสินใจ |
| After the pause part of `playbooks/pickup-and-pause.md` | พักงาน |
| User says "ทำต่อ" | ทำต่อ (read homework first, then do the resume part of `pickup-and-pause.md`) |
| After writing the handoff guide per `playbooks/handoff.md` | ส่งมอบ (send the full guide path) |
| User asks about the system, progress, or "อันนี้ถูกไหม" | ผู้ใช้ถาม |
| User says "สำรวจระบบ" "ทำความเข้าใจ repo" "ซิงก์สมอง" "ซิงก์บอร์ด" | per that command (read-only, no level grading) |

Light work: don't call, unless the brain skill requires a one-line note.

## ไม่มีสกิลสมองกลาง แต่ผู้ใช้สั่ง "สำรวจระบบ"

Same read-only pass (README, app entry point, data schema, CI, `git log --oneline -20`; searching more than ~5 files → `scout`), then summarize in chat in at most 15 lines: what the system does, main parts and data flow (ASCII or Mermaid diagram), how to run it, and questions for a mentor. Then offer in one line to save it as a personal file `docs/system-overview.md`; in a team repo it must be excluded per `playbooks/team-work.md` section 1 item 4.

## รายงาน

In "เสร็จขั้นที่ x/y" and the end-of-work report, add the line `- บันทึก: <ตามที่สกิลสมองกลางกำหนด>` only when that skill was actually called this session. If writing failed, say so plainly; never claim it was updated if it wasn't written. No brain skill → drop this line.
