# Prototype

**We own the decision, not the code.** A prototype is a throwaway tool; the real thing is built afterward with the feature playbook.

The one playbook where "smallest diff" and code-quality standards are inverted: speed over polish, no planning. Rigor goes into picking the right design cheaply. You may propose options the user didn't ask for, and drop one direction to try another.

Use when: a choice can be answered by trying it (layout, interaction, density, behavior, timing, which approach is faster) instead of asking the user.

## ขั้น

1. **State the decision this prototype exists to answer**, clearly. No decision = no prototype; go the feature playbook.
2. **Find references when the design space is still wide open.** Gather prior art, summarize themes, colors, layouts for the user to pick a direction before building. Skip if the direction is already clear.
3. **Build throwaway work in a scratch folder separate from real source.** Visual work: plain HTML/CSS/JS or the lightest stack, CDN dependencies, a hot-reload dev server. Behavior or timing work: the smallest script that asks the question. No real framework, no tests, no abstractions. Label it clearly as throwaway.
4. **Comparing several variants: put them behind one switcher** (button or hotkey), each labeled. This explores options exhaustively at low cost.
5. **Verify on the real surface.** Visual: screenshot every variant and try the interactions. Behavior: log timings, print output, or watch the render. Observation is this playbook's test.
6. **Present options, trade-offs, and a recommendation.** Keep the conclusion, discard the code, hand the chosen direction to the feature playbook to build for real.

**Questions only real users can answer** (e.g. "ลูกค้าชอบโปรวันเกิดไหม" "หน้าแต้มแบบไหนคนกดมากกว่า"): a rough prototype may be hidden behind a feature flag and opened to a few people. If the repo already has a flag system, opening it to real users is a deploy; state clearly in the report who can see it. Set criteria up front: which numbers to watch and when to discard. No usage → delete the flag and the code. To keep it, rebuild with the feature playbook; never polish the rough version into the real thing.

**รายงาน:** variants tried, evidence (screenshots or observed output/timing), trade-offs, our recommendation, the scratch path, and a plain statement that it's throwaway.
