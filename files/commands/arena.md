---
description: Run the arena skill - 5 independent candidates, 3 decimal judges, highest score wins
---

Run the `arena` skill on the following task:

$ARGUMENTS

If the task above is empty, ask the user for the task first.

Load the `arena` skill with the `skill` tool (`id: "arena"`), then follow its
workflow exactly:

1. Phase 0: write the shared brief with acceptance checklist under
   `.arena/<run-id>/`, isolate candidate output paths.
2. Phase 1: spawn 5 independent `arena-worker` subagents in parallel on the
   exact same brief.
3. Phase 2: spawn 3 `arena-researcher` subagents ONLY if the task asks to make
   a landing page or choose among designs. Otherwise write RESEARCH.md as
   skipped and skip research entirely.
4. Phase 3: spawn 3 independent `arena-judge` subagents in parallel. Each
   verifies claims and scores every candidate `X.XX/10` (two decimals) with
   weighted rubric sub-scores and cited evidence.
5. Phase 4: compute mean, median, min per candidate to two decimals. Highest
   mean wins; tie-break median, minimum, then fresh blind judge. Write
   `.arena/<run-id>/RESULTS.md`, deliver the winner, and report the score table.
