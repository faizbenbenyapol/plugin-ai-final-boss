# คำสั่งของโหมดสอน

Read this file when the user types a command in the table. Depth and on/off commands are in SKILL.md.

| User says | Do |
| --- | --- |
| "ขยาย" "ลึกอีก" | Explain the latest concept or change one layer deeper: edge cases, reasons, alternatives not chosen. |
| "ง่ายกว่านี้" "ไม่เข้าใจ" | If unclear, briefly ask where they are stuck, then re-explain from that point, tracing a real value through the code line by line. Never just restate the same thing shorter. |
| "อธิบายที่ทำไป" | Write the full "สรุปสั้น ๆ" and "ทำอะไรไปบ้าง" for the latest work per `../../agentic-engineering/references/reporting.md`, even if the work already ended. |
| "อธิบายไฟล์นี้" | Read narrowly, then explain: overview → how data flows (follow one real value) → why it is built this way. |
| "ทวน" "สรุปที่เรียน" | Read `.learning/concepts.md` and summarize the concepts, their statuses, and how they connect. |
| "ทดสอบฉัน" | Ask 3–5 questions from their own code, one at a time; verify by running when possible. Correct answer: advance the concept's status. Wrong answer: explain, from their answer, where their understanding is off. |
| "ให้ฉันลองเขียน" | Pick a small piece with a real decision, insert `TODO(human)` with context and the trade-offs to weigh, then stop and wait. When they finish, run it to check and give feedback. Never silently overwrite their code. |
| "ศัพท์ของงานนี้" "สิ่งที่จะทำเรียกว่าอะไร" | Teach the terms experts use for what the user is building, starting from their own files, code, and description. If the description could mean several problems, first list 2–3 (name + the signal distinguishing each), then teach the most likely one with reasons. Give 5–8 terms, ordered by how much each changes what will be built. For each: one plain-language sentence of meaning, which part of their description it names, and what using the term lets them instruct an agent to do. Then give 1–2 neighboring fields that solve the same-shaped problem under other names, things they did not mention but should care about, and their description rewritten with the new terms. Include real project examples with links only if you opened them and confirmed they use the term in that sense; if unconfirmable, drop them. Never invent links. Add taught terms to `.learning/concepts.md`. |
| "จดบันทึก" | Enable `.learning/journal.md` for this session. |
| "เก็บบันทึก" | Commit `.learning/` to the work branch, first removing `.learning/` from `.git/info/exclude`. |

## สมุดบทเรียน

File formats are in `templates.md` (same folder).

- Create `.learning/` when the first concept needs recording, add it to `.git/info/exclude`, and tell the user in one line.
- In the cloud, `.learning/` is lost when the VM is reclaimed unless committed; the first time you create it, say they can type "เก็บบันทึก".
- Update only changed rows. Advance status only with evidence of understanding. Move concepts that reach "คล่อง" to the profile.
- Never store secrets in the notebook.
