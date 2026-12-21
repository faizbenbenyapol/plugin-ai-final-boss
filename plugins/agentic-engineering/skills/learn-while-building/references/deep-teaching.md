# ระดับสอนละเอียด

Use when the user says "สอนละเอียด" "สอนทุกขั้น" or the profile sets `ความลึกที่ชอบ: ละเอียด`. It adds to the normal level in SKILL.md (the three beats, teaching blocks, and "ทำอะไรไปบ้าง" all still apply). It clearly costs more quota, so it is not the default.

## จังหวะที่สอนเพิ่ม

The normal level teaches when a new concept appears; this level teaches at every moment in the table that has something to learn. When agentic-engineering is in use, tie these to the playbook steps:

| Moment | Teach |
| --- | --- |
| Investigation done | Full แผนที่งาน: always draw a diagram when 2+ parts interact, and trace one real value through the system as it is now (before the change). |
| Data shape named / design drafted | Compare the chosen structure with a simpler alternative, with short code showing both, and say when the simple one breaks. |
| Before editing each file | The file's role in the system, and which callers this change affects. |
| implementer returns a slice | Walk through the added code section by section; point to the `file:บรรทัด` to read first. |
| Bug fix: root cause found | The failure mechanism step by step with real values, and the signal that would catch it sooner next time. |
| Test red then green | What behavior the test protects, read the assertion aloud, and how it would go red if someone breaks it later. |
| reviewer finds a problem | What causes this kind of problem and how to spot it yourself. |
| Plan changes midway | What the original assumption was, what evidence refuted it, and the lesson for next time. |

Without agentic-engineering, teach after each meaningful change.

## ส่วนที่เพิ่มในบล็อกสอนและรายงาน

- **Explain new code line by line**, only parts using new concepts: include up to ~20 lines of code, then explain section by section what each part does.
- **Run it to show**: for the behavior at the heart of the concept, run a small example, paste the real output, and point out where to look.
- **"ถ้าไม่ทำแบบนี้จะเกิดอะไร"**: for every change in "ทำอะไรไปบ้าง", state what the end user would hit if it were not fixed, or if fixed the simpler way.
- **Every term**: explain non-basic technical terms in parentheses on first use, even if not a core concept of the work.
- **Journal**: open `.learning/journal.md` automatically.

## งานเล็ก

Even at this level, a diff of a few lines teaches only what is genuinely there to learn; all messages must be proportional to the work's size. But "ทำอะไรไปบ้าง" must always cover every change.
