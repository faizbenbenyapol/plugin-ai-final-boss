# แผนโมเดลและโควตา Claude Pro

The user is on the Pro plan: limited quota shared between chat and Claude Code. This skill is adapted from pstack, whose author has almost no token limits, so every spot that burns quota without adding quality is adjusted. **Save on reading, number of rounds, and model choice. Never save on verification or explanations to the user.**

## ทำไมไฟล์ใน repo ช่วยประหยัด

Every request resends the whole context; the longer the chat, the more each round costs. The requirements file, `docs/progress.md` and the handoff guide let you **`/clear` between phases without losing understanding**: a new session reads short files instead of carrying a long chat.

## ตารางเฟส → โมเดล

The agent cannot change the main session's `/model` itself. **Tell the user in one line at a phase change**, only when the recommended model differs from the current one.

| Phase | Main-session model | Notes |
| --- | --- | --- |
| Requirements gathering, medium tier | Sonnet | Most questions come from the playbook; Opus not needed |
| Requirements and design, full tier, or architecture decisions | Opus or `/model opusplan` | `opusplan` uses Opus for planning and switches to Sonnet for execution |
| UI design plan | Sonnet | Opus when the user is unhappy with the direction after one full round |
| Implementing code per plan | Sonnet | Default for most work |
| Searching wider than ~5 files, or condensing a long log | agent `scout` (Haiku) | Dispatch only when worth it; dispatching every time is not |
| 2 failed fix rounds (attack assumptions) | Stay on Sonnet; if still stuck, write `docs/progress.md`, then `/clear` and switch to Opus | Never switch mid long chat (see next section) |
| Full-tier review | agent `reviewer` (Sonnet; Opus for money/auth/real data) | Medium tier: lead reads the diff itself |
| Handoff guide, commits, docs | Sonnet | Assemble from existing artifacts; don't reread code |

Put the recommended model in the "โมเดลที่แนะนำ" column of the plan table in the requirements file so the user sees the whole job at once.

## สลับโมเดลเฉพาะตอนเริ่มบริบทใหม่

Prompt cache is bound to the model. Switching `/model` mid long chat reprocesses the whole context on the new model, the most expensive moment. So always recommend switching together with `/clear`, unless the chat is still short.

Models available to the Pro plan in Claude Code change over time, and the default may not be Sonnet. At the first task of a session, have the user check `/model` once. If the plan has no Opus, use Sonnet for every phase and compensate with smaller slices and a more detailed plan in the file.

## จุดที่ควร `/clear`

1. After requirements are confirmed and committed.
2. Between phases of a large task, after writing `docs/progress.md` (`playbooks/pickup-and-pause.md`).
3. After handoff, before starting a new topic.

When recommending, prepare a restart message the user can copy-paste:

```
แนะนำ: /model sonnet แล้ว /clear จากนั้นพิมพ์:
"ทำงานต่อตาม docs/requirements/<ชื่อ>.md ขั้น <n> (บันทึกล่าสุดอยู่ใน docs/progress.md)"
```

Recommend at most once per phase change. If the user doesn't follow it, keep working; never stop to wait.

## ปรับจาก pstack ให้เข้ากับ Pro

| pstack / source skill (unlimited tokens) | Here (Pro) |
| --- | --- |
| Dispatch an implementer agent every slice | Lead writes it; dispatch only large, fully separable slices |
| Multi-agent bake-off of several designs | Sketch two designs mentally, full tier only (`references/design.md`); bake-off when the user asks |
| Several parallel reviewers, or multiple review-fix loops | One reviewer, full tier only; loop only on blocking-level items |
| Run the full test suite many times, many seeds | Run relevant tests first, full suite once at the end; multi-seed reruns only for concurrency work or flaky tests |
| 3–5 UI prototypes | 2–3 variants in one file or one route (`plugin-kill-generic-ui` references/variants.md) |
| Screenshot every state | Screenshot main states and mobile; assert remaining states via DOM/Playwright |
| Read the repo broadly to understand | grep first, read line ranges, never reread a file |
| Separate docs (intent, spec, plan) | One requirements file including the plan + one handoff guide |
| Opus effort xhigh default for all code work (pstack 0.15.43) | Sonnet default, Opus per table above. No role uses effort `max`; hardest work may go up one level, at most to `xhigh` |
| Top model above Opus used when the user says so, or Opus fails the same brief 2 rounds | Same: if the plan's `/model` has a model above Opus, use it only when the user names it, or Opus fails the same brief at the same gate 2 rounds. Difficulty alone doesn't count; tell the user which condition triggered it |

## โควตาใกล้หมด

If the user says quota is nearly out, or `/usage` shows near full: finish the current slice to a committable point, write `docs/progress.md`, and tell the user what message to resume with. Never start a new slice halfway.

If the user says **"เต็มกำลัง"**, lift this file's limits for that task, but still state the recommended model.
