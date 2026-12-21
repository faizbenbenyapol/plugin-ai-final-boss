# งานใหญ่ / ไม่เข้ากับ playbook ไหน

**The first deliverable before code is the workflow:** a phase sequence with rigor tuned to the task, done scientifically, leaving a decision trail the user can audit after letting it run.

Work touching only 1–2 files with an obvious approach needs no plan: tell the user in one line and use a narrower playbook.

Use for: migrations across many sites, ambitious multi-part changes, multi-phase or multi-PR work, work the user will leave and trust later even if the feature playbook would fit, or when no playbook fits.

## ขั้น

1. **First tell the user this task uses a lot of quota.** Split into one phase per session and add phases A–E to the task list (open `references/principles.md` only for the items used).
2. **A. Frame.** Understand before committing. Don't start running until you can state:
   - "Done" as a checkable, falsifiable condition.
   - Scope in numbers: approximate unit count, effort, and obstacles found while exploring.
   - Rigor level, biased high: more for one-way irreversible or wide-impact steps, less for reversible low-risk steps. Rigor means gates and evidence, not "try harder".
   Frame with `playbooks/kickoff.md`: ask all questions the user must decide in one round up front so remaining phases can run long without stopping, and agree on the checkpoints the user wants. Present the frame and trade-offs before committing to long work. If the user is present, wait for one frame confirmation for multi-hour work. If the user gave full autonomy or is away, write the frame as the first decision-log row and start; don't wait.
3. **B. Design the workflow.** Break into independently landable units, ordered most unknown and risky first; scaffold and verification before features.
   - Build the verification harness before implementing, with a baseline from the pre-change state, so results read as "old vs new".
   - One-way irreversible decisions: sketch designs per `references/design.md`. Mechanical work with a clear shape may skip. Re-sketching an agreed design is over-engineering.
   - Decide what runs in parallel; split only along real seams, each agent in its own worktree. Don't over-split.
   - For work repeated over many units, build leverage (codemod, script) before splitting.
   - Open questions answerable by running: close them with a prototype (`playbooks/prototype.md`) before writing the plan. Ask the user only product or taste questions no experiment can settle.
   - Write the designed phase list to a file (`docs/plans/<ชื่อ>.md`); this is what the user reviews. For multi-PR work, open the file with PR order and the dependency graph (which PRs branch from trunk, which wait on which), then give each PR its own heading as a checkbox: depends on, files touched, the one change it makes, what will be visible, how to verify. **A PR counts as verified only when all 3 boxes are ticked: unit, real use (walk the real surface with a clear scenario and pass condition), and perf (if relevant: metric, method, trunk baseline measured first, failing number).** Tests alone are not enough. PRs that change user interaction wait for the user to look before merge.
   Then add the designed steps to the task list between phases C and D.
4. **C. Loop.** Each unit is an experiment: state the hypothesis, make the smallest change, measure against the condition on the real thing; keep if it advances, revert if not. Verify each unit before starting the next; don't batch verification to the end.
   - Always verify from artifacts, not agent reports. If it passes too easily, suspect the check first.
   - Dispatched work needs a judge. An agent that games the gate: reset it and tighten the brief. If the gate itself is wrong, fix the gate as separate work, not by routing around it.
   - Verdict: ผ่าน / ไม่ผ่าน / สรุปไม่ได้. Never hide negative results.
5. **D. Keep the trail.** Decision log per `references/decision-log.md`, one row as each step finishes, not all at the end. At this scale, commit the log for reviewers to read in the PR.
6. **E. Verify and hand back.** Verify the whole against phase A's conditions on the real product, not just the harness. Recurring fixes along the way become gates: lint, check, or script.

**รายงาน:** the designed workflow, rigor level and why, plan and decision-log paths, what met the conditions, what is outstanding, and a "ควรดู" section.
