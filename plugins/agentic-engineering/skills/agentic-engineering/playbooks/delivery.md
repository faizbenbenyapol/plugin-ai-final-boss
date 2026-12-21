# ส่งมอบ (commit และ PR)

Run at the end of every playbook that changes code; read-only playbooks skip it. Light level: only the Commit section. **Mid and full level: always continue with `playbooks/handoff.md` (handoff manual)** before reporting done.

**Commit on the work branch and push the work branch without asking** (on cloud, `CLAUDE_CODE_REMOTE=true`, always push before finishing — the VM can be reclaimed). **Opening a PR and merging require asking first** per SKILL.md item 5. Open PRs with `playbooks/pull-request.md`.

## Worktree และ branch

- Work on a branch off main; never edit main directly (unless the user or repo says to work on main). Parallel agents each get their own worktree.
- Branch dirty with unrelated work: extract a patch, open a new worktree, then apply.
- Worktree too tangled to fix: restart from main and redo minimally.

## Commit

- Commit often. Each commit should stand alone and the sequence should read as reasoning: failing test before fix, deletion before reshape, baseline before change, scaffold before feature. Set this order while committing so you needn't reorder later.
- Later fixes go in new commits. If one belongs to an earlier commit, use `git commit --fixup=<sha>`, then before shipping squash with `GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash <base>` (non-interactive). Reorder the whole set when needed with `git reset --soft <base>` and recommit file group by file group. Never rewrite history on an already-pushed branch unless the user asked.
- Stage only intended files (`git add <files>`).
- Before committing, reread the whole diff per "เช็กก่อนส่ง" in `references/code-quality.md`: remove debug code, unevidenced "just in case" code, and unused imports; check that edited functions have Thai comments that still match the code.
- Run the repo's lint and typecheck before pushing; never skip hooks. Pre-existing warnings unrelated to this work: don't fix (bloats the diff); report them in one line. Repos without lint config: don't add one.

## ข้อความ commit: หัวข้ออังกฤษ รายละเอียดไทย

**Title (first line) in English**, Conventional Commits `type(scope): subject`, no trailing period, ≤ ~72 chars. Types e.g. `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `perf`. Scope = part of the system. Subject is imperative and names the real symbol if it's the core of the change, e.g. `fix(cart): stop double charge when retrying checkout`

**Body in Thai**, one blank line after the title. Write so someone opening `git log` half a year later understands without reading the diff; don't repeat the title. Use this structure; drop sections that don't apply:

```
fix(cart): stop double charge when retrying checkout

ปัญหา: ลูกค้ากดชำระเงินซ้ำตอนเน็ตช้า ระบบตัดเงินสองครั้ง
เพราะ retry ส่ง request ใหม่โดยไม่มีรหัสกันซ้ำ

แก้ยังไง: สร้าง idempotency key (รหัสกันทำซ้ำ) ครั้งเดียวต่อคำสั่งซื้อ
แล้วส่งรหัสเดิมทุกครั้งที่ retry ฝั่ง payment จึงรู้ว่าเป็นรายการเดิม

ตรวจยังไง: test ใหม่จำลองกดซ้ำ 3 ครั้ง เดิมตัดเงิน 3 ครั้ง ตอนนี้ 1 ครั้ง

Co-Authored-By: ...
```

- Technical terms may be transliterated; symbol names, paths, and commands stay in their real English.
- Commit trailers (`Co-Authored-By:`, `Claude-Session:`, `Fixes #12`) stay English in their standard form; never translate.
- Very small commits (typo, import): a one-line Thai body is enough.
- Pass multi-line messages via heredoc or `git commit -F <ไฟล์>`, not stacked `-m` flags that lose blank lines.
- **Exception:** if the repo's `CLAUDE.md`, `CONTRIBUTING.md`, or commitlint explicitly sets a language, follow the repo and tell the user in one line. In personal repos, don't infer English from old commit history.
- **Team repos:** follow format and language in `docs/team-rules.md` (`playbooks/team-work.md`). If no rule is written yet, follow the team's commit history (`git log --oneline -20`), since others read the same log, and add it as a question for the mentor.
