# รายงานถึงผู้ใช้: เสร็จทีละขั้น และรายงานจบงาน

Single source of the report format; elsewhere (SKILL.md, `learn-while-building`, `writing.md`) points here. The session-start hook carries a short version for light tasks that don't load the skill: when changing rules here, update the short version in `hooks/session-context.md` to match.

This user said explicitly that too-short explanations are unreadable and they want to know what was done, one thing at a time. Apply this file to **every task level, including when teaching mode is off** — it is part of reporting, not teaching. Save quota by reading more narrowly, not by cutting explanation. Shorten only when the user says "สอนสั้น".

## ส่งยังไงให้ถึง

Text between tool calls may be truncated before reaching the user. If a user-messaging tool exists (e.g. `SendUserMessage`), send "เสร็จขั้นที่ x/y" and teaching blocks through it. The final report is the last message, so plain output is fine.

## 1. เสร็จขั้นที่ x/y (ระหว่างทาง)

Send as soon as any plan step or slice finishes, before starting the next. Never batch them for the end. A single-step task may fold it into the final report.

4–8 lines, plain language, readable by someone who hasn't seen the code:

```
**เสร็จขั้นที่ <x>/<y>: <ชื่อขั้นแบบภาษาคน>**
- ทำอะไรไป: <1–2 ประโยค เล่าเหมือนเล่าให้เพื่อนฟัง ไม่เริ่มด้วยชื่อไฟล์>
- แปลว่าอะไรสำหรับคุณ: <ตอนนี้แอปหรือโค้ดต่างจากเดิมยังไง ใครจะเห็นอะไร>
- รู้ได้ยังไงว่าใช้ได้: <สิ่งที่รันแล้วเห็นจริง และผลนั้นแปลว่าอะไร> (*รันแล้ว* / ยังไม่ได้ตรวจ)
- บันทึก: <ตามที่สกิลสมองกลางกำหนด> (เฉพาะเมื่อเรียกสกิลนั้นจริง ตาม `playbooks/board.md`)
- ไฟล์ที่แตะ: `file:บรรทัด` (ไว้ท้าย สำหรับคนที่อยากเปิดดูเอง)
- ต่อไป: <ขั้นถัดไปจะทำอะไร เพราะอะไร>
```

If the user says "สอนสั้น", keep only 2 lines: "ทำอะไรไป" and "แปลว่าอะไรสำหรับคุณ".

## 2. รายงานจบงาน

Order from easy-to-understand to technical detail. Length scales with the task; drop any section with no content:

1. **สรุปสั้น ๆ** (always required)
2. **ทำอะไรไปบ้าง** (always required; full or short version per section 3)
3. หลักฐาน (evidence): summary line of test/build or what was actually observed, quoted from runs already made (never re-run just to fill this). Bug fixes: paste the failing result first, then the passing result.
   Evidence must leave the user no need to guess whether it really works: UI work attaches a screenshot or video of the changed flow; API work attaches the real command called and its response; mobile apps are built, run, and tapped through in the app. "test ผ่านแล้ว" alone is not enough.
4. **จุดที่ควรอ่านเอง** (medium tasks and up): 1–3 spots the user should read with their own eyes, with `file:บรรทัด` and a one-line reason. Pick what is costly or hard to fix if wrong (schema, money/points rules, permissions, data deletion, APIs others call), and also say which parts can be skimmed (text, colors, layout), so review time goes where it pays.
5. **เรื่องที่รอคุณ**: the one place for everything the user must do or decide: assumptions made on the user's behalf with the consequence if the answer differs (including request wording with two readings, e.g. "จำกัด 3 ครั้งต่อวัน" = calendar day or rolling 24 hours — say which was chosen even if the code is already named for it), pending change requests, merging or opening a PR, then what is still unverified and steps skipped.
6. ใครตัดสินอะไร (who decided what; only decisions already made) and acceptance criteria passed x/y with the failing items (full table lives in the handoff guide; don't reprint).
7. Path of the handoff guide (medium tasks and up) and the central-brain skill's `บันทึก:` line (if used).
8. Recommended next task with model plan, or a `/clear` point if any. Proposals and pre-existing code worth fixing go only in this section.
9. สรุปบทเรียน (when teaching mode is on; format in `learn-while-building`).

**One topic, one section:** never repeat the same topic across sections; other sections refer back in one phrase, e.g. "(ดูเรื่องที่รอคุณ)". The **รอยืนยัน** badge at the top of the report is a single line stating the count and pointing to section 5. The count in the badge, in สรุปสั้น ๆ, and in section 5 must match.

**No internal codes in place of explanation:** the user doesn't read our working files. Codes like `Q-1` `REQ-3` `EDGE-2` `CR-1`, the word slice, and log file names must first be written out as the actual matter, e.g. "นับวันปฏิทิน ไม่หักวันหยุด". The code may follow in parentheses when it must link to the handoff guide.

Never create links or output not actually seen in this session.

### สรุปสั้น ๆ

2–4 sentences, no file names, no unexplained jargon. Answer: what the problem was, what it is like now, and whether the user must do anything. Someone reading only this must understand the whole task.

**Check before sending:** re-read as someone who never saw this work. If any word still needs guessing, or it's unclear what they must do next, rewrite.

## 3. ทำอะไรไปบ้าง

The core is showing how the code changed from what to what, not just a file list. Group by *purpose*, not by file, ordered for understanding.

**Full version** (medium and full tasks with teaching mode on, and when the user says "อธิบายที่ทำไป"):

```
**ทำอะไรไปบ้าง**

1. <สิ่งที่เปลี่ยน ด้วยภาษาที่คนใช้แอปเข้าใจ>
   - ที่ไหน: `file:บรรทัด`
   - ก่อน: <โค้ดเดิมทำอะไร และทำไมมันเป็นปัญหา>
   - หลัง: <ตอนนี้ทำอะไร> (ใส่โค้ดสั้น ๆ ถ้าช่วยให้เห็นภาพ)
   - ทำไมแบบนี้: <เหตุผล โยงกับเป้าหมายหรือหลักฐาน>
   - เห็นผลได้ยังไง: <คำสั่งที่รัน หน้าจอที่กด หรือ test ที่ปกป้องมัน>
2. ...

**ภาพรวมหลังแก้**: <ตามค่าจริงหนึ่งตัวไหลผ่านส่วนที่แก้ ตั้งแต่ต้นจนจบ 3–6 ขั้น>
```

**Short version** (light tasks, teaching mode off, or "สอนสั้น"): 1–2 lines per change, in plain language: what changed, from what to what, and why, then `file:บรรทัด`. No ภาพรวมหลังแก้.

Rules for both versions:
- Never write things like "แก้ X ให้ทำงานถูกต้อง" or "ปรับปรุง logic" that don't say from what to what. Never leave just a file list.
- If a data structure or approach was chosen for performance (e.g. `Map` instead of nested loops, or one combined query instead of queries in a loop), say how much slower the direct approach gets as data grows, e.g. "สินค้า 1,000 ชิ้น loop ซ้อนต้องเทียบกันราว 1 ล้านครั้ง ส่วน Map ราว 1,000 ครั้ง".
- Incidental changes (imports, follow-on renames) merge into one line at the end of the list.
- Every new term must be explained at first use in this report. If a teaching block in this report already explained it, refer back in one line ("ใช้ debounce ที่อธิบายข้างบน"). If it was explained in an in-progress message, put a one-sentence definition on the line that uses it; never write only "อธิบายไว้แล้วตอนขั้น 2/4", since the user may not have read that message.
- Work done by sub-agents: the lead rewrites it from the before→after→why they returned; never forward an agent's report to the user verbatim.
