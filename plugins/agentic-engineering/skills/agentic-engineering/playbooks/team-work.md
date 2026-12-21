# ทำงานในทีม (repo บริษัท ฝึกงาน หรือ repo ที่มีคนอื่นทำร่วม)

Use alongside the task's main playbook, not instead of it. Open this file on any signal: user says it's company, internship or team work; `git shortlog -sn | head` shows people other than the user; remote is a company org; or `CONTRIBUTING.md`, `CODEOWNERS`, `.github/pull_request_template.md` exists. On detection, tell the user in one line: "repo นี้เป็นงานทีม จะใช้กติกาทีม"

## หลักใหญ่ 4 ข้อ

1. **Team rules beat the skill's defaults.** Code comment language and density, commit and PR format, branch names, style and all process follow the team. Unchanged: chatting with the user, teaching and chat reports stay Thai.
2. **The user, not the AI, must answer review questions.** Every shipped line must be something the user can explain themselves in front of the mentor, so iron rule 2 is stricter here; see section 4 "ซ้อมรีวิว".
3. **Company material is confidential.** Don't read or display `.env`, keys, tokens or customer data. Don't send company code or data to external websites or tools.
4. **Don't break others' work.** Don't overwrite, delete or reformat others' code this task doesn't touch. Don't change shared things without asking.

## 1. ครั้งแรกใน repo (ทำครั้งเดียวต่อ repo)

1. **Ask about AI policy before anything else.** Ask whether the company allows AI on this code, which tools are allowed, and what must not be sent. If the user doesn't know, draft a short question for them to ask the mentor. While waiting, you may read and explain code but don't touch secret files. If the session has the central-brain skill, ask about note-taking as that skill specifies, in the same message.
2. **Survey team rules in one turn** (ls and grep first, read only the parts you need): `README`, `CONTRIBUTING.md`, `CODEOWNERS`, PR template, `.github/workflows/` (what CI runs), lint/format/commitlint config, `git log --oneline -20` (commit format and language), `git branch -r | head` (branch names), and comment language in files near the work.
3. **Summarize "กติกาทีม" in ≤10 lines** for the user to confirm: branch names, commit format and language, PR template and language, comment language, test/lint/build commands, who reviews, ticket system. Anything not found goes in as "คำถามสำหรับ mentor" instead of guessing.
4. **Keep personal files out of the team repo.** This skill's files (`docs/requirements/`, `docs/handoff/`, `docs/progress.md`, `.learning/`) and the team-rules note `docs/team-rules.md` belong to the user alone.
   - First check the team doesn't already use these paths: `git ls-files docs/requirements docs/handoff docs/progress.md docs/team-rules.md .learning | head`. On collision, use `.personal/` instead of `docs/` everywhere in this task.
   - Add the paths to `.git/info/exclude` (ignored on this machine only, never committed). **Never edit the team's `.gitignore`**; it's shared.
   - If the team wants such docs in the repo (e.g. `docs/adr/` already exists), write them in the team's format instead.
   - On cloud (`CLAUDE_CODE_REMOTE=true`) excluded files won't be pushed; send them to the user before the session ends.
5. Write confirmed rules to `docs/team-rules.md`. Later sessions read this file instead of re-surveying.

## 2. รับงาน

- **Work from a ticket or mentor:** put the ticket ID in the requirements file and branch name (if the team does that).
- **Kickoff questions the user can't answer** (business rules, correct behavior, scope): never guess. Bundle them into one short message in the team's language for the user to send to the ticket owner or mentor themselves, and wait for answers before doing that part.
- **Estimate size:** tell the user roughly how big the task is. If bigger than the ticket looks (>1–2 days or touches several modules), recommend telling the mentor at the start, not near the deadline.
- **Stuck time limit:** stuck on one thing >45 minutes with no progress → suggest it's time to ask a teammate and help write the question: what they want to do, what they tried, what they saw (short log or error), where they suspect the cause. Questions like this get fast help and teams like the habit.

## 3. ระหว่างทำ

- **Branch from latest main:** `git fetch`, then branch from `origin/<branch หลัก>`, named per team rules.
- **Keep up with main at least daily** via rebase or merge, whichever the team uses. Never rewrite history on a branch others have pulled.
- **Conflicts (two people edited the same spot):** never take "ours" or "theirs" wholesale. Read both sides, understand each side's intent, and merge so both survive. If unsure of the other side's intent, have the user ask that commit's author (`git log -1 <sha>`). Run tests after every conflict resolution.
- **Scope = the ticket.** No drive-by refactors, no whole-file formatter runs, no typo fixes in other files. Unrelated problems: note them and suggest the user open a separate ticket. Small diffs review easier and pass faster.
- **Code like the house:** mimic neighboring code's patterns, naming, structure, error handling and tests before `references/code-quality.md`. If they conflict, follow the team and tell the user where it differs from the skill's advice.
- **Code comments:** language and density per the team. If the team writes English, comments are English; don't comment every function if the team doesn't. Thai learning explanations go in chat and `.learning/` instead. If unsure what the team uses, check neighboring files and add it to the mentor questions.
- **Flag shared things clearly:** adding/upgrading dependencies, CI, central config, shared env, migrations, APIs other teams call, files under another team's `CODEOWNERS`. Allowed without asking, but put each in its own commit and write the reason in the PR for team review.

## 4. ก่อนขอรีวิว

1. **Run like CI:** run the lint, typecheck and test suite CI runs (see the workflow) and make it pass locally first.
2. **Self-review:** read the whole diff as a reviewer: remove debug code and `console.log`, remove unintended files, check no secrets or real data in the diff (`git diff origin/<branch หลัก> | grep -iE "key|secret|token|password"`).
3. **PR size:** about ≤400 lines, one ticket per PR. Split large work per `playbooks/large-task.md`, or open a draft PR (not ready to merge) early so the team can check direction.
4. **ซ้อมรีวิว (mandatory in team work):** before opening a PR, ask the user 3 questions a real reviewer would ask, e.g. why this approach, what happens if X breaks, how was it tested. The user answers in their own words. For any they can't answer, explain until they understand, or rewrite that code simpler. Never open a PR the user can't yet explain. The user may order a skip; warn in one line.
5. **PR description:** team template and language, link the ticket, say how to test, attach screenshots for UI work. If team policy requires disclosing AI help, do so.

## 5. รับคอมเมนต์รีวิว

- **One at a time.** For each, do exactly one of: fix as asked / explain reasoning with evidence / ask back when unclear. Skip none.
- **Accept team taste** (e.g. variable names, file splitting). Push back only where there's evidence of a bug or slowness, and politely. Review comments critique code, not people.
- **Draft replies for the user to post.** The AI doesn't reply to comments on the user's behalf unless the user explicitly says so.
- **Fixes go in new commits.** No force-push during review unless the team does that, so reviewers see what changed. Then reply "แก้แล้วใน `<sha สั้น>`".
- **Same comment again:** add it as a rule in `docs/team-rules.md` per `playbooks/correct.md` so there's no third time.

## 6. สื่อสารกับทีม

- **Standup (daily update):** when the user asks, draft from `git log` and `docs/progress.md` with three parts: what I did yesterday, what I'll do today, what's blocking. Short, plain, in the team's language.
- **Flag blockers and delays early:** if work will be later than promised, remind the user to tell the mentor as soon as they know, not on the due date.
- **Every message to others is only a draft** (chat, email, ticket, PR comment); the user sends it.

## 7. ปิดงาน

- In team work **the PR description is the handoff the team sees.** `docs/handoff/` is still written per `playbooks/handoff.md` but kept private per section 1 item 4.
- After merge: update ticket status and delete the branch per team rules, then record review lessons in `.learning/`.
