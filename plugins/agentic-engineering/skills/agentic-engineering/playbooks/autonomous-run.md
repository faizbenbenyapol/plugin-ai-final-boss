# รันยาวจนจบ

**We own the end condition. Define "done" first, then drive there without stopping.**

Use for: "ทำจนกว่า test จะเขียว" "ไปนอนแล้ว ทำต่อ" "วนจนกว่าจะผ่าน" — a single job with a clear end condition (multi-PR programs use `playbooks/large-task.md`).

## ขั้น

1. **If the user is still here, do `playbooks/kickoff.md` before launching.** Ask every question that will need deciding along the way now, since no one will answer after launch. List the commands that must not run while unattended (reboot, delete, deploy) and, with the user's OK, block them with permission deny rules or a pre-tool hook; a written ban alone can slip. No way to block: tell the user before launch.
2. **Before round 1, write the end condition as a checkable sentence, plus a round cap** (default 5 unless the user sets one) and, if the user is leaving, a stop time or quota limit they agreed to. E.g. all tests green, bug repro steps pass, all N PRs pass CI, pixel diff is 0.
3. **Choose a wake mechanism.** If there's an event to wait on (CI, merge), use a command that waits on the event or a background agent that notifies when it happens. Otherwise use the longest acceptable time interval (`/loop` or a scheduled task, whichever exists), since each in-session round resends the whole context.
4. **Each round: the smallest change evidence supports.** Check against the condition; progress → commit; no help → discard. Back out "just in case" changes; don't let them ride along. Verify one unit before moving to the next.
5. **Problems found along the way that block the goal are ours:** broken skill, related bug, flaky checker, failing tool. Fix it ourselves as separate work (its own commit or PR), then return to the main goal. Don't park reversible work waiting for the user. Notify only for: opening a PR, merge, and irreversible actions (ask first per SKILL.md item 5; meanwhile continue other parts); decisions the user must make that the work agreement doesn't cover (take the reversible path, log it as an assumption awaiting confirmation, continue, per kickoff); and genuine dead ends.
6. **Log every round** in the decision log (`references/decision-log.md`), one row per round: what changed, did the condition move. Compaction is lossy: after one, reread the end condition, the banned commands and the log before the next round.
7. **Stop at the condition or the round cap.** On a plateau, change approach within the cap. At the cap or a dead end, report; don't spin. Never weaken the condition to declare victory.

**รายงาน:** end condition, round count, what landed, what was discarded, final condition status, decision log path, and a "ควรดู" section.
