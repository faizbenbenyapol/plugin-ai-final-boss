# ตั้งโปรเจกต์และเปลี่ยนบทเรียนเป็นระบบ

## เปลี่ยนบทเรียนเป็นระบบ

- **Telling the AI the same thing a 2nd time** means turn it into something enforceable, highest to lowest: architecture that makes the mistake impossible → type → lint/CI whose error message says what to use instead → test → a rule in `CLAUDE.md` (last; only for matters needing judgment). Full procedure in `playbooks/correct.md`. An instruction you must repeat is the symptom; structure is the cure.
- **Lint before writing your own rules.** Before writing a new lint rule, check ready-made rule sets that catch AI-code patterns, e.g. Dillon Mulroy's anti-slop rules or Factory's ESLint plugin (search the package name and current status before proposing). Enable as warnings first, then promote to error only the rules with no false positives. Adding the dependency is allowed without asking per SKILL.md item 5; mention it in the report.
- **Decisions live next to the code.** Reasons discussed in chat, Slack, or docs outside the repo get lost; one day someone asks "ทำไมแต้มคิดแบบนี้" and the answer is buried in a three-month-old chat. Record them in the requirements file (who decided what) or `docs/decisions/` in the same commit as the code, so people and the next agent find them.
- **Non-trivial work: build leverage.** Codemod, script, generator, or check script. Do the first unit by hand to learn the recipe, then write the tool; prove it by running on the first unit and diffing against the hand-made result. Citing this principle with no tool file in the diff means it wasn't done.
- **Recurring checks** (nightly tests, checklist PR review, stale-doc checks) become a scheduled task or routine.

## ของที่โปรเจกต์ควรมี

If missing, propose creating once per project (ask first; don't propose for light-level work; if the user is away, write a one-line proposal in the report and don't wait). The template is written into the user's repo as-is (Thai):

```markdown
# CLAUDE.md
## ภาษา
- ตอบผู้ใช้เป็นภาษาไทยเสมอ รวมข้อความระหว่างทาง คำถาม task list และรายงาน ศัพท์เทคนิคใส่อังกฤษในวงเล็บได้
- title ของ commit/PR เป็นอังกฤษ body เป็นไทย
## คำสั่ง
- ติดตั้ง / รัน dev / test / lint / typecheck: ...
- ตรวจแอปจริง: ใช้สกิล verify-<app> (ถ้ามี)
## แผนที่โปรเจกต์ (สั้น อัปเดตเมื่อโครงสร้างเปลี่ยน)
- src/core/    : logic หลัก ไม่ import UI/DB
- src/adapters/: ต่อ DB, API ภายนอก
- src/ui/      : หน้าจอ
## ข้อตกลง
- ...
## กฎและสิ่งที่บังคับใช้ (เพิ่มเมื่อ AI พลาดเรื่องเดิมซ้ำ)
| กฎ | บังคับด้วย |
| --- | --- |
| ห้าม import DB ใน src/core | lint rule `no-restricted-imports` |
| ... | เอกสารเท่านั้น (ต้องใช้วิจารณญาณ) |
```

**The language lines in `CLAUDE.md` are the most important part of this template**, because `CLAUDE.md` loads every session and survives `/compact`, while skill instructions may be lost when context is compacted. If `CLAUDE.md` exists but lacks these lines, add them without asking (light work too) and mention it in the report.

If language still slips, propose a hook in `.claude/settings.json` (ask first, since it changes tool config). Hook output is injected into context on every user message and after compaction:

```json
{
  "hooks": {
    "UserPromptSubmit": [{ "hooks": [{ "type": "command", "command": "echo 'ตอบเป็นภาษาไทย ศัพท์เทคนิคใส่อังกฤษในวงเล็บได้'" }] }],
    "SessionStart": [{ "matcher": "compact", "hooks": [{ "type": "command", "command": "echo 'ตอบเป็นภาษาไทย ศัพท์เทคนิคใส่อังกฤษในวงเล็บได้'" }] }]
  }
}
```

Also `docs/requirements/`, `docs/handoff/`, `docs/decisions/`, `docs/progress.md`, `.claude/skills/verify-<app>/` as the work needs; don't create them all on day one. Don't build a wiki, index or MCP server that restates the code: it goes stale on every change, and grep plus reading the code is cheaper. Notes hold what code can't say: decisions, failed experiments, where things run.
