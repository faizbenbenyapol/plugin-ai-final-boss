# แก้นิสัยพลาดซ้ำ

The user keeps correcting the AI on the same thing in this project. Goal: change the repo so the next agent can't make that mistake.

Assume every code editor is an agent that sees only the files it opens, copies the nearest example, and takes the shortest path that compiles. Design the repo so a change that looks right from one file is right for the whole repo.

## ขั้น

1. **Find mistake categories.** Read recent commits, reverts, review comments, `CLAUDE.md`, and comments explaining workarounds. Group into categories; a category counts if it occurred 2+ times.
2. **Fix each category at the highest workable layer.** Try top-down:
   1. **Architecture makes it impossible.** Each piece of state has one owner; each task has one supported path; hide internals so a wrong import breaks; one source of truth instead of hand-synced lists; delete old paths and dead code agents would copy.
   2. **Types make wrong state unwritable.** If it still compiles, add a lint or CI check whose error message names the file, type, or function to use instead. If the wrong pattern is already widespread, fail only when a change increases its count.
   3. **Behavior tests.** Fix or delete tests that still pass when behavior breaks, or break when only internals change.
   4. **Docs or `CLAUDE.md` rules are the last resort.** Use only for judgment calls, since an agent can skip them and nothing breaks. Make judgment rules prominent and attach a real past mistake as an example.
3. **Fix and prove.** Most frequent category first, one commit per category. Prove the new check fails on the real past mistake (checkout the old commit or reinsert the bad code, then run). The same command must run both locally and in CI. Exceptions go on that line with a reason, expiry date, and human approval.
4. **Maintain the rule table** in `CLAUDE.md`, mapping each rule to what enforces it (template in `references/project-setup.md`). When the user corrects us, fix the mistake and add a rule. A rule that exists but nothing enforces = a repeat mistake: fix at the highest layer in the same change. Delete a rule once the mistake can no longer happen. Keep only lessons still true months later that change what the next agent does; no fast-changing details (SHA, version numbers, counts). `CLAUDE.md` rules already enforced by tooling (including existing rules the repo's lint or formatter catches) may move straight into table rows; say so in the report. Edits to skill files the user didn't request: propose a list first and wait for approval.
5. Do `playbooks/delivery.md`.

**รายงาน:** each category with evidence (commits/comments where it occurred), the layer chosen and why higher layers didn't work, plus output showing the new check fails on the old mistake.
