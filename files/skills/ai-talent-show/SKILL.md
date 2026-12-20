---
name: ai-talent-show
description: >
  Competitive multi-agent talent show for complex problems and tasks with many
  valid solutions. Works in OpenCode, Claude Code, and Codex. Runs 5 isolated
  candidate subagents on one shared brief, then 3 independent judge subagents
  score every candidate from 0.00 to 10.00 with two decimals and cited evidence.
  Highest mean score wins. Adds 3 design-researcher subagents ONLY for
  landing-page or design-choice tasks to benchmark against a big successful
  real-world work found online. Use for "talent show", "best solution", "solve
  this 5 ways", "compare approaches", "who did it better", high-stakes builds,
  designs, copy, architecture choices.
---

# Ai-talent-show

Five candidates build independently. Three judges score blind. Highest decimal
mean wins.

## Constants (do not reduce)

| Setting | Value |
|---|---|
| Workers | 5, isolated, same brief, parallel |
| Judges | 3, independent, no conferring, parallel |
| Researchers | 3, conditional, paired 1:1 with judges |
| Score | 0.00-10.00, always two decimals (`4.64/10`) |
| Work dir | `.ai-talent-show/<run-id>/` |

`REFERENCE_RESEARCH = true` ONLY when the task asks to make a landing page
(or web page design) OR to choose among designs/layouts/themes/visual
directions. Otherwise false: skip Phase 2 entirely.

## Client playbook

Use the client you are running in. The workflow, brief, rubric, and outputs are
identical in all three.

| Client | Start the run | Spawn a subagent |
|---|---|---|
| OpenCode | `/ai-talent-show <task>` or the `skill` tool with `id: "ai-talent-show"` | `task` tool, agent `talent-worker`, `talent-judge`, or `talent-researcher` |
| Claude Code | `/ai-talent-show <task>` or ask Claude to use the `ai-talent-show` skill | subagent / Task tool, `subagent_type` = agent name |
| Codex | `$ai-talent-show <task>` or pick it in `/skills` | subagent tool with the agent name from `~/.codex/agents/` |

- If a named agent preset is missing, spawn a general subagent and paste the
  matching contract from the "Worker / Judge / Researcher contract" sections
  below into its prompt.
- Send all calls for a phase in one message so they run in parallel.
- Codex default concurrency is 3 subagents. If the client cannot run 5 at once,
  start the first batch and queue the rest. Keep all 5 candidates and all 3
  judges; raise the limit with `[agents] max_concurrent_threads_per_session = 5`
  in `~/.codex/config.toml` for full parallelism.
- If the client has no web tool for researchers, set their digest to
  "web unavailable" and let judges use first principles.

## When to use / skip

Use: complex problem, many valid solutions, open-ended build/design/copy/
strategy, high-stakes deliverable, explicit competition request.

Skip: trivial lookup, single-answer math, mechanical one-file fix, or when the
user asked for one specific approach.

## Phase 0 - Brief and isolation

1. Create run id `YYYYMMDD-HHMMSS-<4 hex>` and dir `.ai-talent-show/<run-id>/`.
2. Write `.ai-talent-show/<run-id>/BRIEF.md`:
   - Original user request verbatim
   - Goal and deliverable
   - Constraints and non-goals
   - Acceptance checklist (5-12 checkable items)
   - Worker output contract
   - `REFERENCE_RESEARCH: true|false` + one-line reason
3. Isolation:
   - Task edits existing files: give each candidate its own copy or git
     worktree at `.ai-talent-show/<run-id>/candidate-{1..5}/`.
   - Task creates new artifact(s): each candidate gets `candidate-{1..5}/`.
   - Answer-only task: candidates return answer inline; main agent saves it to
     `candidate-N/ANSWER.md`.
4. Keep all run files under `.ai-talent-show/`. Do not touch user files except
   final winner delivery.

## Phase 1 - 5 candidate workers (parallel)

Spawn 5 subagent calls in one message. Agent: `talent-worker` if available,
else a general subagent with the worker contract below.

Worker prompt template:

```
You are candidate <N> of 5 in an Ai-talent-show competition.
Other candidates solve independently; you never see their work.

BRIEF:
<paste BRIEF.md>

OUTPUT PATH: <candidate-N path>

Rules:
- Solve the brief end-to-end. Follow the acceptance checklist.
- Work only in OUTPUT PATH. Never read or modify other candidates.
- No subagents, no questions. Make sensible assumptions and list them.
- Verify your own work (tests, build, render check) where possible.

Return: summary (3-6 bullets), artifact paths, verification commands+result,
assumptions/limitations (1-3 bullets).
```

Wait for all 5. On failure or timeout retry that slot once. Still failed:
write `candidate-N/FAILED.md` and continue.

## Phase 2 - Design reference research (conditional, parallel 3)

Run ONLY if `REFERENCE_RESEARCH = true`. If false, write
`.ai-talent-show/<run-id>/RESEARCH.md` = "Skipped: task is not
landing-page/design-choice" and go to Phase 3.

If true: spawn 3 `talent-researcher` subagents in parallel, researcher i paired
with judge i. Save each digest to `research-<i>.md`:

```
Reference: name + URL
Why successful: awards, recognition, authority, scale (no invented metrics)
Benchmark criteria: 5-8 checkable criteria (hero, hierarchy, typography,
  color, CTA, trust, motion, responsiveness, accessibility)
Judge checklist: what to compare
```

Rules: real URLs only, verify pages load, benchmark only (no copying), under
400 words. If web is unavailable, digest says so; judges use first principles.

## Phase 3 - 3 judges (parallel)

Spawn 3 `talent-judge` subagents in parallel (general subagent fallback with
the judge contract below). Judge i gets:

- `.ai-talent-show/<run-id>/BRIEF.md`
- all candidate paths, summaries, verification outputs
- `research-<i>.md` when Phase 2 ran

Judge duties:

- Inspect all 5 candidates. Verify claims: read files, run tests/builds,
  inspect renders or outputs where possible. Check each acceptance item.
- Cite exact evidence: `path:line`, command output, behavior, or URL.
- Score every candidate `X.XX/10` with exactly two decimals.
- Weighted rubric:

| Criterion | Weight | What it measures |
|---|---|---|
| Requirements & correctness | 35% | Does it do what the brief asks? Does it work? |
| Completeness | 20% | All parts delivered, nothing stubbed |
| Craft & quality | 25% | Design/code/copy quality; design tasks also use hierarchy, typography, color, CTA, trust, responsiveness, accessibility |
| Robustness | 10% | Edge cases, failure modes, maintainability |
| Evidence & verification | 10% | Proves claims with tests/checks |

- Overall = weighted sum of criterion sub-scores (each 0.00-10.00), rounded to
  two decimals.
- Research benchmark (if supplied): compare candidates against it without
  expecting copying.
- Do not consult other judges, edit artifacts, spawn subagents, or ask
  questions.

Scoring anchors: 9.00-10.00 exceptional; 7.00-8.99 strong; 5.00-6.99
acceptable; 3.00-4.99 weak; 0.00-2.99 broken or fails task. Use real spread;
never default to 7.x.

Required judge output (save to `judge-<i>.md`):

```
JUDGE <n>
candidate-1: 4.64/10 | req 5.00, complete 4.50, craft 4.40, robust 4.20, evidence 4.80
  evidence: <path:line, command output, or behavior>
  reference: <benchmark note or n/a>
candidate-2: ...
ranking: candidate-X > candidate-Y > ...
confidence: high|medium|low
```

Malformed or missing output: retry that judge once with a format reminder.

## Phase 4 - Tally, report, deliver

1. Parse scores for all candidates from the 3 judges.
2. Per candidate compute mean (2 decimals), median, minimum, spread (max-min).
3. Winner = highest mean. Tie-break: highest median -> highest min -> one fresh
   blind judge scoring only the tied candidates.
4. Write `.ai-talent-show/<run-id>/RESULTS.md`:
   - Score table sorted desc: rank, candidate, J1, J2, J3, mean, median, min,
     spread
   - Winner and why (which criteria separated it)
   - One line per loser
   - Judge agreement note (spread; flag if > 2.00)
   - Reference benchmark used (if design mode) or "research skipped"
   - Path to winner artifact
5. Deliver to user: winner, score table, 2-4 line rationale, how to inspect.
   Do not merge runner-ups unless user asks. If the mean gap is under 0.25,
   say the race was close.

Example results table:

| Rank | Candidate | J1 | J2 | J3 | Mean | Median | Min |
|---|---|---|---|---|---|---|---|
| 1 | candidate-2 | 9.10 | 9.20 | 9.06 | 9.12 | 9.10 | 9.06 |
| 2 | candidate-1 | 8.20 | 8.00 | 8.28 | 8.16 | 8.20 | 8.00 |

## Guardrails

- Always 5 workers and 3 judges; 3 researchers only for landing-page or
  design-choice tasks. Never fewer, never extra.
- Parallel calls inside each phase; phases run in order.
- Identical brief for every worker; strict isolation between workers and
  between judges.
- Judges always score decimals to two places and cite evidence. No score
  without verification unless the judge states why verification was impossible.
- Research only for landing page or design choice tasks. Never research other
  tasks.
