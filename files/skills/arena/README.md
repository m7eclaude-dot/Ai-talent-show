# Arena - OpenCode Talent Show

Competitive multi-solution skill for OpenCode.

- 5 independent candidate subagents solve one shared brief in isolation.
- 3 independent judges verify claims and score every candidate `0.00` to
  `10.00` with two decimals using a weighted rubric.
- Highest mean wins. Tie-break: median, then minimum, then fresh blind judge.
- Landing-page or design-choice tasks only: 3 researcher subagents find a big
  successful real-world reference online for judges to benchmark against.
- All run files live in `.arena/<run-id>/` with `BRIEF.md`, `judge-<n>.md`,
  optional `research-<n>.md`, and `RESULTS.md`.

## Files

- `skills/arena/SKILL.md` - full workflow, rubric, tally rules, guardrails
- `skills/arena/README.md` - this file
- `commands/arena.md` - `/arena <task>` slash command
- `agents/arena-worker.md` - candidate preset, spawned 5x
- `agents/arena-judge.md` - judge preset, spawned 3x
- `agents/arena-researcher.md` - design benchmark preset, 3x conditional

## Invoke

- Slash command: `/arena <task>`
- Natural language: "use the arena skill on ..."
- Or call the `skill` tool with `id: "arena"`.
