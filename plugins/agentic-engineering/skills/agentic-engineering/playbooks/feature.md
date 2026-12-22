# ฟีเจอร์

**We own the design: plan, check, prove.** Lead writes it itself by default; dispatch agents only per SKILL.md item 3.

## ขั้น

1. **Investigate the parts you'll touch, narrowly,** and search for reusable existing code before writing new functions.
2. **Frame the task jointly per `playbooks/kickoff.md`:** restate understanding, ask about decisions that are the user's (scope, behavior, edge cases, done criteria) with recommendations, then write the work agreement and wait for one confirmation before editing the first file — at every level, not just full level (skip when the user says "ตัดสินใจเองได้", but still write the file). Write `docs/requirements/<ชื่อ>.md` for every feature. Questions answerable by running something: build a small prototype instead of asking.
3. **Name the data shapes and the structure that organizes them** before writing logic: state machine over scattered booleans, table/registry over long if-else, typed model over re-guessing shapes across files. If it crosses function boundaries, sketch the design per `references/design.md` (full level needs two wholly different designs).
4. **Work in verifiable slices:** read the slice's REQ rows → build → check against acceptance criteria → commit → next slice (checkpoint in `playbooks/kickoff.md`). To deviate from the file, file a change request first. **Cut vertical slices, not layers.** Never plan "finish the database → finish the backend → then the screen": by the time you can click anything, the code is a thousand lines and failures are hard to locate. Make the first slice thin but through every layer until it shows on the real surface (e.g. a screen showing fake data you can click through), then wire the API, then the database, step by step. Fake data is temporary scaffolding: put it in one place with the comment `// ชั่วคราว: แทนด้วย <ของจริง> ใน slice <n>`, and the slice that wires the real thing must remove it in the same commit. Before reporting done, grep for `ชั่วคราว:` must find nothing. Exception: a schema or persisted data shape must be agreed in step 3 before the first slice, even if the first slice doesn't use it yet. **Slice size ≈ 100–200 diff lines**; split anything bigger. **Every slice runs the existing feature test files that the slice touches**, not just new tests — AI often makes new things pass while breaking old ones. The full suite runs once at the end, per SKILL.md item 4. Shape interfaces around what callers need. Tests use hand-written fakes over mock libraries when possible. Changing a shared primitive means updating and checking every user of it. If there are truly multiple workstreams, state in the plan what must come first, which streams are independent, and which state is shared-write.
5. **Read the whole diff yourself** against the spec. At mid level with cross-module changes, check against the red flags in `references/design.md`.
6. **Verify on the real surface** (SKILL.md item 4). "สรุปไม่ได้" or wrong surface is not ผ่าน.
7. **Full level:** do blast radius, then dispatch `reviewer` in attack mode.
8. **Run `playbooks/delivery.md`:** small, ordered commits (scaffold before feature).
9. **Write the handoff manual per `playbooks/handoff.md`** every time.

**Report:** what was built for whom, which design and why, evidence, done criteria item by item, who decided what, and what the user still must decide.
