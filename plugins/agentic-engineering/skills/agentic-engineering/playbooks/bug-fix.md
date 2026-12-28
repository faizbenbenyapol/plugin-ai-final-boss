# แก้บั๊ก

**We own this: plan, check, prove.** Lead investigates and fixes itself by default; dispatch agents only per SKILL.md item 3.

Work like a scientist: every shipped line traces to runtime evidence. "Just in case" extras that "should help" are hypotheses; don't ship them. When evidence refutes a hypothesis, back out the code it led you to write. Ship only the smallest change the evidence supports.

## ขั้น

1. **Reproduce it yourself on the same surface the user hit** (CLI: run the command; UI: open the screen; API: call it for real). If it doesn't occur, synthesize the trigger, tighten conditions, or add logs until it does. Ask the user to reproduce only when you truly can't reach that point, with a specific reason, after going as far as you can. If the "correct behavior" is unclear (no test, spec, or doc says, and multiple readings fit), ask the user per `playbooks/kickoff.md` before fixing; never choose yourself — fixing a bug in the wrong direction creates a new bug.
2. **Find the root cause by bisection.** Form several hypotheses (use `playbooks/investigation.md` on the relevant subsystem and `git log` for regressions). Each round, pick the experiment that cuts the problem space most, gather runtime evidence, eliminate. If state is unclear, add logs and read values at runtime; never guess. Confirm the surviving *mechanism* with runtime evidence before planning the fix. If the cause is obvious from reading code, skip the multi-hypothesis ritual: confirm that one hypothesis with one run (e.g. print the value that proves the mechanism) and move on.
3. **Ask "why" until you reach the first point where code decides wrong**, then ask whether the breaking state is valid for the system. If the system can really be in that state, the breaking code is the cause; handle it there. If the state shouldn't occur, a guard at the crash site hides the bug; find who creates that state (guards, retries, swallowed errors, clamped values, discarded state are common ways bugs get hidden). If it breaks only after restart, suspect persisted state first: config, cache, lock file.
4. **Plan the fix.** If it crosses function boundaries, sketch the design first (`references/design.md`), then fix in the narrowest scope.
5. **Search for the same pattern.** Fix every other spot with the same mistake; this doesn't count as exceeding scope. If the decisive fact took deep digging to find, propose a cheap always-on signal (log, assert, metric) that would have shown it from the start.
6. **Verify on the original surface.** The item-1 repro steps must pass. "สรุปไม่ได้" or wrong surface is not ผ่าน; say so. A unit test shows branch behavior; it doesn't prove the bug is gone.
7. **Order commits so the failing test precedes the fix** (first commit: red test; next: the fix that turns it green). Do this when the bug has a proper local test path. If the test would be expensive, need a big harness or heavy mocking, or is unclear, use the closest check instead (repro script, browser automation, log assertion). No test beats a bad test (testing mocks, coupled to internals, time-dependent). One red run and one green run are the evidence; quote them, don't re-run them.
8. Run `playbooks/delivery.md`.

**Report:** what broke, root cause, the fix, how verified — paste the failing output then the passing output verbatim — and other spots fixed for the same pattern.
