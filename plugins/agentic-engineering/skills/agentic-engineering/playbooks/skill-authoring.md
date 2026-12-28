# เขียนหรือแก้สกิล และวัดผลก่อนออก

**We own the skill's voice.** Applies to writing or editing `SKILL.md`, a skill's `references/` or `playbooks/` files, `CLAUDE.md`, `AGENTS.md`, agent prompts, and rule files AI reads (adapted from pstack 0.15.51's Authoring a skill and Eval playbooks with the `no-prose` skill).

Text AI reads is resent every request, so it costs quota every time the skill loads. Goal: the least text that still changes the agent's decisions.

## ขั้น

1. **Split into individual claims.** Read the part to edit and sort each sentence into 3 kinds: duplicates what code, types, scripts or lint already say (delete) · decidable the same way every time (move to lint, test or script per `playbooks/correct.md` item 2, then delete the sentence; never keep it alongside the check) · needs judgment (keep as text). Keep rules on safety, money, and irreversible actions until real enforcing code exists and is proven. Deleting or moving claims in a file the user asked to edit is in scope: do it without waiting, then report what was deleted and which tool enforces it. If `CLAUDE.md` uses the "กฎและสิ่งที่บังคับใช้" table (`references/project-setup.md`), a tool-enforced rule shrinks to one row in that table, ~10 words max (short rule name plus the enforcing rule or file name; exceptions and details live in the check's error message), and is removed from the conventions list. Never write explanations, examples, or new headings duplicating the check, since that is still text resent every request.
2. **Write short.** Command; don't explain why unless the rule is confusing without it. Point to other files or skills by path instead of repeating. Things used only by some tasks go in a file opened when needed, not in a file loaded for every task. Unsure whether a sentence changes decisions → delete it.
3. **Check structure.** Frontmatter has `name` and `description`; `description` says both what it does and when to use it (the only thing the system sees before loading); referenced files and skills exist. If validation commands exist (`claude plugin validate`, repo check scripts), run them.
4. **Decide whether to evaluate.** Typo fixes, file moves, or mechanical changes: no. New rules or changes meant to alter agent behavior: evaluate per next section. If the user didn't ask, say in one line roughly how many agents' worth of quota it costs, and ask first.
5. **Rules expire.** When the main model changes, or a skill seems to slow work down, propose an evaluation whose control has the suspect rule removed. Same result without it → delete the rule (safety, money and irreversible-action rules stay, per step 1).
6. Do `playbooks/delivery.md` (versioned plugin skills: bump the version and write notes per repo rules).

## วัดผลแบบไม่รู้รุ่น (ฉบับประหยัดโควตา)

1. **Lock before running.** Write to a file before the first run: old version (control) and new version; 1–2 tasks resembling real user requests; machine-decidable checks (e.g. "report has heading X", "doesn't touch file Y"); and the criterion for shipping the new version. Criteria cannot change after seeing results. If the edit could make the skill overreach on unrelated work, add one control task where the skill should change nothing.
2. **Hide what is measured.** Worker agent prompts must look like real user input: no eval, test, judge, compare, benchmark in folder names, file names or prompts; don't mention other versions; don't have the agent list which rules it used. Judge by output, not by its claims.
3. **Run** each version at least 2 runs per task (models are stochastic), each run a fresh agent in its own folder. Differences within the rerun spread are inconclusive.
4. **Machine-judge first.** If checks decide it, no judge needed. If needed, one judge sees both versions' outputs under random labels (A/B), not version names, scores on 3–6 criteria in one pass, then runs again with labels swapped. Results that flip when swapped count as ties; check whether the winner is merely longer.
5. **Read every output yourself.** If your view differs from the judge's, the criteria are ambiguous or the judge is biased; tell the user.
6. **Cut per the locked criteria.** A new version that fails the criterion is discarded or shortened; never rationalize keeping it. For multi-part edits, ablate one part at a time (if quota allows) so unhelpful sentences don't ride along. Errors that recur every run become a check, not more text.

**รายงาน:** what changed in the skill (before → after), sentences deleted or moved into checks, and if evaluated: tasks, checks, locked criterion, results per version with spread, judge scores for both label-swapped runs, tokens used, and a recommendation: ship, shorten, or discard.
