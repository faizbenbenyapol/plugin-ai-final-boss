# การตรวจแบบละเอียด

**Confidence ladder.** For every claim the work's correctness depends on, climb as high as is cheap, then state where you stopped:

| ขั้น | Meaning | ป้าย |
| --- | --- | --- |
| 1 | Asserted, nothing backing it | เดา |
| 2 | Can point to a real `file:บรรทัด` | อนุมาน |
| 3 | Traced step by step showing the failure case can't happen | อนุมาน |
| 4 | Wrote and ran a script/test that calls real code and fails loudly if we're wrong | รันแล้ว |
| 5 | Reproduced in the real running app | รันแล้ว |

**Three verdicts:** ผ่าน / ไม่ผ่าน / สรุปไม่ได้. "สรุปไม่ได้" or checking the wrong surface is not "ผ่าน". Never hide negative results.

**Verify on the same surface where the problem occurs.** Library or module with no app in the repo: the surface is calling its public API with real input (step 4 can count as pass; state that apps using it weren't checked). CLI: run the real command. UI: walk the changed flow; screenshot only the main state and mobile, assert other states via Playwright or DOM since images eat quota. API: call it for real. Migration: replay real data. Storage: read the value back. Performance: compare traces. A unit test shows branch behavior; it doesn't prove the bug is gone.

**Suspect the observation first.** A check that fails oddly or passes too easily: suspect the check before the system. Read real values and real exit codes, not trimmed logs or an agent's summary. A failing test must fail for the expected reason.

**Write check scripts instead of eyeballing.** Scripts are re-runnable and let others verify. Keep output as evidence.

**Test behavior, not internals.** Imagine two edits: one breaks behavior (test must go red), one changes internals with the same result (test must stay green). Fix or delete tests that fail either.

## งบการรันเทส

Test runs block the turn, and on a slow suite one run costs more wall time than all the reading. A study of SWE-bench agents (ISSTA 2026, "To Run or Not to Run") found ~9 test runs per task; restricting runs cut time ~50% with no significant drop in fix rate, and 15–34% of validation runs only hit environment errors. Keep every verdict and every check that tests something new (edge cases, random inputs, old-vs-new comparison); cut repeats that can't change a verdict.

- **Cheapest command first** (one look at `package.json`, `Makefile`, `CLAUDE.md`): one file or one test name, e.g. `node --test path`, `pytest path -k name`, `vitest run path`, `go test ./pkg -run Name`. Non-interactive (`CI=1`, never watch mode) and bounded (`timeout 120 …`); start servers in the background and kill them after.
- **Already-red tests: no separate baseline run up front.** When the final full run fails in tests your change doesn't touch, run only those files once on the base commit (`git stash`, or a temporary worktree). Red there too = pre-existing: write the names down, don't debug, fix or re-run them unless the task is about them, list them in เรื่องที่รอคุณ.
- **Slow suite (≳60 s):** run the single full suite in the background (`run_in_background`) and keep working on the commit message, handoff and report draft, then read the result. Never poll with `sleep` loops. If it fails, fix, re-run only the failing files; re-run the full suite only if the fix touched shared code.
- **Flaky:** fails then passes with no code change: at most one re-run, label it flaky, report it. **Environment error** (missing dependency, port in use): fix it once or report it; never retry the same command unchanged.
- **What invalidates a run:** edits to code or tests it covers. Comments, docs, commit messages and the report don't.
- **Agents:** the brief gives the targeted command and what already passed. `implementer` runs only its slice's tests; `reviewer` runs only what its attacks need. The lead's one final full run is the "ran it ourselves" evidence for everything.

**Separate review (full level, or user asks).** Send `reviewer` only the spec and commit range. It must try to break the change and report only findings with command + output proof. The lead re-runs every finding's command before believing it. Self-review or passing tests don't count as separate review.

**Attack the assumption** when 2 fixes still fail at the same gate:
1. Write in one sentence what both fixes jointly "believe".
2. Find an observation whose result would differ if that belief were wrong, and run it. Look at the distribution of failures, not just magnitude. Make it a re-runnable script.
3. Belief wrong → root cause is elsewhere; find what the failures share that the old belief didn't predict. Belief right → ask "why" one level deeper.
4. Fix by removing the condition that causes it, not by adding a cleanup mechanism.

Never start a new fix round before writing down and testing the assumption.
