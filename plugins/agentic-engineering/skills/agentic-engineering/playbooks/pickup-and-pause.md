# รับงานต่อ / พักงาน

Two halves of one thing. Pause well and whoever resumes (or our own new session) won't have to guess.

## พักงาน

**We own a clean stop:** leave a checkpoint an agent starting from zero can pick up. Use only when the user says to pause, or says they'll shut down/restart. If the user says "ทำต่อ" or "ไปนอนแล้ว ทำต่อ", never pause. If context is merely near full, do only step 4 (write the note) and keep working.

1. **Stop at a safe seam.** Finish or back out the current step; start nothing new; cancel nested agents.
2. **Do nothing irreversible to pause.** Don't open a PR; don't push if never pushed before.
3. **Don't lose work.** Commit pending edits as a single `wip:` commit on the current branch. If the tree is broken, say so in one line of the body.
4. **Write the resume note to a file** `docs/progress.md` (or a user-specified path): เป้าหมาย, กำลังทำอะไร, ความคืบหน้าและอะไรตรวจแล้ว, สถานะปัจจุบัน, ขั้นต่อไป, ไฟล์สำคัญ, กับดักที่เจอ. If a decision log exists, point to it instead of duplicating.

**รายงาน:** where in the work we are, what's on disk, what's still only in our head (give paths, don't paste diffs), the commit made, whether the tree is clean, and the first action on return. This is a pause, not an end-of-work report.

## ทำต่อ

**We own the resume point. Read the prior trail; don't redo.**

1. **Find the prior trail:** `docs/progress.md`, decision log, pushed branch, `git log`, or a summary the user gave. Read the tail first, then walk back to decision points. Long trail → `scout` condenses it into a timeline.
2. **Rebuild state:** branch and worktree, what's landed (`git log`, `git diff` vs base), pending tasks, decisions made. The prior trail is trustworthy data; don't try to re-prove everything.
3. **Compare done vs pending.** Identify the resume point. Don't re-run old repro steps; don't redo finished work.
4. **Hand remaining work to the matching playbook** and choose: continue, deliver the finished recommendation, uphold or reverse a prior verdict, or summarize lessons from failed work. This playbook ends here.
5. **Verify inherited claims against the original goal on the real thing.** A prior round's "ผ่าน" report is not evidence. A status or how-it-works note that contradicts the code or a run: fix or delete it now so the next session doesn't inherit the error (decision log: add a superseding row). Code that contradicts the requirements file is a possible bug, not a stale note.

**รายงาน:** where the old work stopped, what was inherited, what was redone (should be none), the resume point, and the outcome.
