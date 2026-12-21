# Decision log

A decision trail the user can come back and audit. Use for long tasks, unattended runs, multi-phase work, and work the user will review later. Other playbooks needing a trail use this file; don't invent a new format.

## รูปแบบ

One TSV file, one row per decision, every field on one line. Evidence is a pointer, not a paragraph. Cell values are written in Thai (see example).

| Column | Meaning |
| --- | --- |
| `ts` | ISO8601 time |
| `phase` | Phase or workstream |
| `decision` | What was chosen or done, one line |
| `why` | Reason in plain words; if a principle drove it, say it directly, not as a jargon label |
| `evidence` | Verifiable pointer: SHA, PR number, `file:บรรทัด`, artifact/trace/screenshot path |
| `result` | Outcome: `test เขียว`, `ถอย`, `pixel-diff 0`, `สรุปไม่ได้`, `ค้าง` |

Example (written as if telling a teammate):

```
ts	phase	decision	why	evidence	result
2026-10-24T09:02:00Z	frame	นับงานก่อน ประมาณ 100 component ราว 75 ชั่วโมง	อยากรู้ขนาดก่อนเริ่มงานยาว	commit 3a9f1c2	เจอ 5 เรื่องที่ต้องเคลียร์ก่อนเริ่ม
2026-10-24T09:40:00Z	harness	ถ่าย screenshot เวอร์ชันเดิมก่อนแก้อะไร	จะได้เทียบเก่ากับใหม่และจับการเปลี่ยนหน้าตาได้	scripts/snapshot.sh, baseline/	ได้ภาพอ้างอิง 120 ภาพ
2026-10-24T12:30:00Z	widget	ทิ้งงานของ agent ตัวหนึ่งเพราะ screenshot ว่างเปล่า	ตรวจไฟล์จริงแทนเชื่อสรุปของมัน	worktree reset	ถอย และรัด brief ให้แน่นขึ้น
```

## การบันทึก

Use `scripts/log.sh` in this skill's folder:

```bash
bash <path-ของสกิล>/scripts/log.sh decisions.tsv widget "ย้าย style ของ widget โดยหน้าตาเท่าเดิม" "เปลี่ยนน้อยและผลเหมือนเดิม" "commit 7c21e0a, pixel-diff 0" "เหมือนเดิม test ผ่าน"
```

The script fills `ts`, writes the header when creating the file, strips tabs/newlines from fields, and prefixes `'` to fields starting with `= + - @` (prevents formulas executing when opened in a spreadsheet).

Log decision points and checkpoints, not every action: forks taken, units finished with their check results, changes of direction or rollbacks with cause, blockers, gates fixed. Loop work: one row per iteration.

## กฎ

- **Append-only.** A wrong decision gets a new superseding row; never edit or delete history.
- Evidence from a committed script beats a one-off manual action.
- Default location: `decisions.tsv` in the work dir, or `.audit/<งาน>.tsv` when several jobs run at once. Not committed; commit only for large work where reviewers need the trail to trust the result.
- A session continuing someone else's log makes its first row phase `start` and states the `ts` range of prior rows it did not write.

## ตรวจ log ก่อนส่งคืน

1. **Check the log against what actually happened.** Every row matches a real decision or action; every row's evidence opens and shows what the row claims. Forks, direction changes, or abandoned approaches that affected the work but weren't logged are gaps: add them. Fix with new rows, not by editing old ones.
2. **Find what the user should look at.** Lead does this by default; at full level or when the user asks, send the log and work summary to `reviewer` without doing new work. Look for: decisions with weak or no evidence, checks claimed without evidence, choices that look risky in hindsight (too fast, scope creep, treating symptoms not causes), gaps a skim would miss.

A report for work with a log must close with a **"ควรดู"** section. First line is `ตรวจโดย <โมเดล>` or `ตรวจโดยหัวหน้าเอง (ไม่อิสระ)`, then each issue in plain human language saying what happened when, without citing the log filename or row numbers. Issues already in "เรื่องที่รอคุณ" are not repeated. "ไม่มีประเด็นเพิ่ม" is a valid answer.

Read the log in a terminal: `column -s$'\t' -t decisions.tsv`. On GitHub, a committed TSV renders as a table.
