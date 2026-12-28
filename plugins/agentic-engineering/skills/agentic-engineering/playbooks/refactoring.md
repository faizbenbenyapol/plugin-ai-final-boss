# รีแฟกเตอร์

**We own the contract: structure changes, behavior doesn't.** Unlike a feature (adds behavior) or a bug fix (changes behavior).

If you find a missing feature or a real bug along the way, split it out; ship the structural change first, holding to the old contract. If you'd redesign the whole thing, say so plainly and go the feature playbook. Large structural work across many parts uses `playbooks/large-task.md`.

## ขั้น

1. **Pin behavior first.** Investigate the parts you'll touch to learn the contract, then write a characterization test, snapshot, or output-comparison harness capturing current behavior before moving anything. Areas without tests need a pin before being touched. Type check and lint don't count as pins.
2. **Name the structure the code lacks** (Model the Domain principle). Plain code with a clear shape in one place may stay. A reshape must remove wrong branches or state, not add indirection.
3. **Name the target shape:** if built today, what would the modules, types and call graph be? If it crosses function boundaries, sketch the design per `references/design.md` before moving.
4. **Delete before adding.** Remove dead code, single-caller wrappers, duplicate validators, and unused references first, then add the new shape. Ship only the smallest change reaching the target shape. Back out "might help" cleanup.
5. **Move in small steps with pins staying green** (run the pins for the moved part each step; full suite once at the end). For an API changing shape, migrate all callers and delete the old one in the same round: no shim, no two paths side by side. Verify every rename against real files; renames often miss names in strings, docs, and back-references. Mechanical multi-site work: write a codemod or script (leverage) and run it yourself with a scope: paths, names moved, behavior to preserve.
6. **Prove behavior is unchanged on the real thing**, not "it compiles". Large work: an equivalence check — a script comparing old vs new output, or replaying a recorded baseline. The existing test suite must pass without editing tests; if tests must change, behavior changed — tell the user.
7. **Confirm it's worth keeping.** The measure is reduced reader burden (layers to trace, state to remember). If the diff reduces burden nowhere, back out.
8. **Do `playbooks/delivery.md`.** Small ordered commits: deletion commits first, then the reshape, then follow-up cleanup.

**รายงาน:** structure changed, pins used, evidence of equivalence, reader burden reduced (before → after), what shipped and what was backed out. No new behavior.
