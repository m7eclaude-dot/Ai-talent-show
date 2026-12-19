<div align="center">

# Arena

**Five candidates build. Three judges score. One winner ships.**

[![OpenCode](https://img.shields.io/badge/built_for-OpenCode-8ce7d1?style=flat-square)](https://opencode.ai)
[![License](https://img.shields.io/badge/license-MIT%20(default)-c7fa63?style=flat-square)](LICENSE)
[![Site](https://img.shields.io/badge/documentation-live-8ce7d1?style=flat-square)](https://m7eclaude-dot.github.io/opencode-talent-show/)
[![Version](https://img.shields.io/badge/version-1.0.0-7d8f84?style=flat-square)](CHANGELOG.md)
[![CI](https://github.com/m7eclaude-dot/opencode-talent-show/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/m7eclaude-dot/opencode-talent-show/actions/workflows/validate.yml)
[![GitHub stars](https://img.shields.io/github/stars/m7eclaude-dot/opencode-talent-show?style=flat-square)](https://github.com/m7eclaude-dot/opencode-talent-show/stargazers)

[Website](https://m7eclaude-dot.github.io/opencode-talent-show/) · [How it works](#how-it-works) · [Install](#install) · [License choices](LICENSES.md)

</div>

Arena is a competitive multi-agent skill for [OpenCode](https://opencode.ai). Give one task to **five isolated candidate workers**. Then have **three independent judges** inspect the work, verify claims, and score every candidate from **0.00 to 10.00**. The highest mean wins.

It is built for complex tasks with several valid solutions: implementation, design, architecture, writing, and open-ended problem solving. It is not intended for trivial lookups or one-answer tasks.

## Install

**Windows (PowerShell)**

```powershell
irm https://m7eclaude-dot.github.io/opencode-talent-show/install.ps1 | iex
```

**macOS / Linux**

```bash
curl -fsSL https://m7eclaude-dot.github.io/opencode-talent-show/install.sh | bash
```

The installer places the Arena skill, the `/arena` command, and three agent presets in your OpenCode config directory. It may install GitHub CLI (`gh`) when missing, but it does not force GitHub sign-in.

**Security note:** inspect [install.ps1](install.ps1) or [install.sh](install.sh) before running a remote install command. You can also set `OPENCODE_CONFIG_DIR` to choose the destination.

## Quick start

After installation, run:

```text
/arena Build a pricing page for a CLI tool. Three tiers.
```

Natural language works too: ask OpenCode to use the Arena skill for a task.

## How it works

| Phase | What happens |
|---|---|
| 0 · Brief & isolate | Create a shared brief with an acceptance checklist, then give each candidate a separate output folder or worktree. |
| 1 · Build | Five `arena-worker` subagents solve the same task independently and verify their own work. |
| 2 · Research (conditional) | For landing-page and design-choice tasks only, three `arena-researcher` agents find a real-world reference and prepare benchmark notes. Other tasks skip this phase. |
| 3 · Judge | Three `arena-judge` subagents inspect every candidate, verify claims, and score with evidence. |
| 4 · Tally & deliver | Average the scores, apply tie-break rules when needed, write `RESULTS.md`, and deliver the winner. |

### Scoring rubric

| Criterion | Weight | What it measures |
|---|---:|---|
| Requirements & correctness | **35%** | Does it do what the brief asks? |
| Completeness | **20%** | Are all required pieces present? |
| Craft & quality | **25%** | Quality of the code, design, or writing. |
| Robustness | **10%** | Edge cases and maintainability. |
| Evidence & verification | **10%** | Claims backed by tests, checks, or observable behavior. |

Each category is scored from 0.00 to 10.00. The overall result is a weighted sum rounded to two decimal places.

Ties break by median score, then minimum score, then one fresh blind judge. Arena flags a close race when the top mean gap is under 0.25 and judge disagreement when a candidate's score spread is above 2.00.

### Run count

| Task type | Agent runs |
|---|---:|
| Standard task | 8 (5 workers + 3 judges) |
| Landing-page / design-choice task | 11 (5 workers + 3 researchers + 3 judges) |
| Tie-break | +1 judge |

Failed worker slots are retried once. Malformed judge output receives one format retry; a slot that still fails is recorded so the run can continue.

## Inspect the output

Run files stay under `.arena/<run-id>/`:

- `BRIEF.md` — original task, constraints, and acceptance checklist.
- `candidate-1/` … `candidate-5/` — each candidate's isolated work.
- `research-1.md` … `research-3.md` — design reference notes, when applicable.
- `judge-1.md` … `judge-3.md` — scores and supporting evidence.
- `RESULTS.md` — ranking, mean/median/minimum/spread, and winner rationale.

Only the winner is delivered by default. Runner-up work remains available in the run folder and is not merged unless requested.

The repository includes an example scorecard in [examples/sample-run/RESULTS.md](examples/sample-run/RESULTS.md).

## Included presets

- **arena-worker** — builds one candidate in its isolated output path.
- **arena-judge** — independently checks all candidates and scores with evidence.
- **arena-researcher** — prepares reference benchmarks for design tasks only.

## When to use Arena

Use it when the task has several plausible solutions and comparison is valuable: complex builds, interface design, architecture choices, copy, strategy, or a high-effort deliverable.

Skip it for trivial lookups, single-answer math, mechanical one-file fixes, or when you have already specified the exact approach. Those tasks are usually cheaper and faster with one focused agent.

## Limitations

- Judges may share blind spots with the candidate models; their opinions are not ground truth.
- Polished or verbose work can be overrated.
- Very small score gaps should be treated as noise, not proof of a meaningful quality difference.
- Isolation is workspace-level, not a security sandbox.
- Arena results do not replace human review, especially for high-impact or safety-critical work.

## Repository layout

| Path | Purpose |
|---|---|
| `index.html` | GitHub Pages landing page |
| `install.ps1` / `install.sh` | Windows and macOS/Linux installers |
| `files/skills/arena/` | Skill payload |
| `files/commands/arena.md` | `/arena` slash command |
| `files/agents/` | Worker, judge, and researcher presets |
| `examples/sample-run/` | Example results report |
| `CHANGELOG.md` | Release history |
| `UNINSTALL.md` | Removal instructions |

## Contributing & security

Bug reports, improvements, and documentation fixes are welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md) and follow [SECURITY.md](SECURITY.md) for vulnerability reports.

## License

MIT is the default license in [LICENSE](LICENSE). Additional choose-one licensing options and their canonical terms are documented in [LICENSES.md](LICENSES.md). The options are alternatives, not cumulative requirements.
