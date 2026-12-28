# หลักการ

For when you're truly stuck. General engineering principles are assumed known, so section 1 is only a trigger list; the other sections hold what isn't obvious. When a principle changes a decision, say in the report what changed and why, in plain words, without citing its name.

## ตัวกระตุ้น

| Situation | Ask |
| --- | --- |
| New requirement on an old design | If rebuilt today with this requirement, what would it look like? Design that whole, ship in steps. |
| A new feature adds one more branch, or a second boolean must stay in sync with the first | Which structure is missing (state machine, table, discriminated union, typed model)? Plain code in one place that won't grow may stay. |
| Tempted to add | What can be deleted first? Design for observed usage, not speculative cases. |
| Hard-to-trace code | Can a new reader say in 30 seconds where X comes from and what can change it? If not, cut layers or state. |
| Loops, jobs, lifecycle steps | What if it runs twice, or crashed midway? "Depends on the previous run" → it needs a reconcile step. |
| Several actors write the same file, branch, key or object | Can each write its own and merge on read? Lock only when a single target is a true invariant; instructions are not concurrency control. |
| New internal API beside an old one | Migrate every caller and delete the old one in one pass, unless outsiders depend on it. |
| Convenient to build vs good to use | Choose the user, including colleagues who import or maintain the code. |
| A decision with no precedent | Build 2–3 rough prototypes and compare. |

Procedures live elsewhere: verification, tests and attacking the assumption `references/verification.md` · trusting a number `references/benchmark.md` · root cause `playbooks/bug-fix.md` · repeated corrections `playbooks/correct.md` · what to ask the user `playbooks/kickoff.md`.

## สร้างคานงัด (Build the Lever)

For non-trivial work, build a tool that does or proves it (codemod, script, sqlite query, rerunnable check): reviewers can rerun a tool but can only redo manual work.
- Do the first unit by hand, then build the tool and diff its output for that unit against the manual result.
- A script that covers every unit in one pass beats fanning out to agents. When agents are needed, put the recipe, verification contract and no-touch zones in one file outside the scope they can edit.
- The criterion is non-triviality, not repetition. Build the smallest script, not a framework. No script in the diff means it wasn't used.

## รู้จักศัตรู: ทำไม AI ทำ slop (Know the Enemy)

Use when deciding what to leave to AI, or the user asks why verification is so strict.
- Training rewards ask "did it fix what was asked, and break nothing else?", known from tests in seconds. Nothing asks "will this be easy to change next month?"
- Measured (SlopCodeBench, extending one's own code over many checkpoints): the best model passes all tests of a checkpoint only ~16%, but 66–74% counting only the new feature. AI builds new things but breaks old ones, and prompting "write clean code" helps only at the start.
- So: the human always understands their own system, hard-to-change matters are decided during planning, machines enforce rules, and agents attach evidence a human can check without guessing.
- The most expensive skill is knowing where you must read yourself (a points table in the database) and where you can let go (a button color).
Sources: Dex Horthy, "12 Rules for a Software Factory That Doesn't Ship Slop" (AI Engineer Code Summit) and Orlanski et al., SlopCodeBench
