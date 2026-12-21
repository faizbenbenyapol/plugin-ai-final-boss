# ทีมและการมอบงาน

Every agent starts from zero, must re-read the code, and its requests count against quota on top of the main session. Dispatch only when worth it; if the main session can do it in a few files, do it yourself.

| Role | Who | Does | Must not |
| --- | --- | --- | --- |
| Lead | Main session: Sonnet for general work, Opus only for full-level spec and design | Restates the task, plans, writes light/medium-level code, reviews diffs, reports | Trust an agent's "done" without checking |
| `scout` | Haiku, effort low | Explores code or condenses logs; returns a short summary with path:line | Edit files |
| `implementer` | Sonnet, effort medium (high for hard slices) | Does one slice per brief, runs tests, commits, returns evidence | Work outside the brief |
| `reviewer` | Sonnet, effort high; for money/auth/real-data work pass `model: opus`. Must not edit project files (enforced by prompt; check `git status` after it finishes) | Gets only spec + diff, tries to break it, reports only what it proved by running | See the implementer's chat, edit code |

**effort:** high for work that is costly if wrong; medium/low for clear briefs or read/search work. Raise implementer to high only for complex slices (concurrency, migration, money, auth). If env `CLAUDE_CODE_EFFORT_LEVEL` is set, it overrides the effort in agent files.

**If the session has the `opencode-worker` skill:** work bound for `implementer` or `scout` goes to opencode first per that skill (no Claude quota) when the work is on its "ส่งได้" list. Use Claude's `implementer`/`scout` when the work is on the "ไม่ส่ง" list or the slice needs judgment. `reviewer` is always Claude. The "fresh agent by default" rule below applies to Claude agents; opencode can be continued with `-s` since it uses no Claude quota. opencode briefs need the same mandatory Thai line.

**How to invoke (try in order):**
1. By name: `implementer`, `reviewer`, `scout` (if shown with a prefix, e.g. `agentic-engineering:implementer`, use that).
2. If that fails, use a general agent with `model` per the table, put the rules from `references/agents.md` at the top of the brief, and tell the reviewer explicitly not to edit files.
3. If nothing works, the lead does it, but at full level must tell the user independent review is still missing.

**Rules:**
- **Brief is self-contained but short.** Agents don't see the main chat. Include: user goal, files allowed/forbidden, data shapes, done criteria, test command. Point to files; don't paste long content.
- **Mandatory line in every brief:** "รายงานกลับเป็นภาษาไทย (ชื่อ symbol, path, output ที่แปะตรงตัวเป็นอังกฤษได้) เกณฑ์ใน brief นี้คือเกณฑ์ทั้งหมด ห้ามเพิ่มด่านตรวจเอง ห้ามถามคำถามผู้ใช้ ทางที่ย้อนได้ให้เลือกเองแล้วบอกว่าเลือกอะไรเพราะอะไร ปัญหาที่มีอยู่ก่อนแล้วใน base รายงานบรรทัดเดียว ไม่ต้องแก้" Agents reporting in English are a top cause of the lead slipping out of Thai.
- **`implementer` and `reviewer` briefs must include the absolute path of `references/code-quality.md`**, built from the base directory received when this skill loaded. Agents work in the project folder and can't resolve the plugin's relative paths.
- **Fix rounds, follow-up work, or the next queue item: fresh agent by default.** Send the original brief + later instructions + the previous agent's report and branch. A long-running agent carries a long context resent on every request, so it is usually costlier than a fresh agent with a short brief, and clean context strays less. Continue the same agent only when the work needs state that lives in it and is hard to move: its checkout, uncommitted edits, or processes it left running.
- **Reviewer must not be the author.** Clean context is the main benefit; use a different model too when worth it.
- **Parallel only when the user asks and the work is truly independent.** Each agent gets its own worktree (`isolation: worktree`); never write the same file.
- **The lead owns the result.** Read the diff yourself, write the summary yourself. An agent's "done" is not evidence.
- If separate review isn't possible at full level, tell the user this step is missing. The lead re-runs the command behind every finding before believing it.
