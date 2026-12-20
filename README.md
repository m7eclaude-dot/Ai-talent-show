<div align="center">

<img src="assets/logo.png" alt="Ai-talent-show logo" width="112" height="112">

# Ai-talent-show

**Five agents build. Three judges score. One winner ships.**

[![OpenCode](https://img.shields.io/badge/OpenCode-8ce7d1?style=flat-square)](https://opencode.ai)
[![Claude Code](https://img.shields.io/badge/Claude_Code-8ce7d1?style=flat-square)](https://code.claude.com)
[![Codex](https://img.shields.io/badge/Codex-8ce7d1?style=flat-square)](https://developers.openai.com/codex)
[![License](https://img.shields.io/badge/license-MIT%20(default)-c7fa63?style=flat-square)](LICENSE)
[![Site](https://img.shields.io/badge/website-live-8ce7d1?style=flat-square)](https://m7eclaude-dot.github.io/Ai-talent-show/)
[![Version](https://img.shields.io/badge/version-2.0.0-7d8f84?style=flat-square)](CHANGELOG.md)
[![CI](https://github.com/m7eclaude-dot/Ai-talent-show/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/m7eclaude-dot/Ai-talent-show/actions/workflows/validate.yml)
[![GitHub stars](https://img.shields.io/github/stars/m7eclaude-dot/Ai-talent-show?style=flat-square)](https://github.com/m7eclaude-dot/Ai-talent-show/stargazers)

[Website](https://m7eclaude-dot.github.io/Ai-talent-show/) · [See it work](#see-it-work) · [Install](#install) · [How it works](#how-it-works) · [License choices](LICENSES.md)

<a href="https://m7eclaude-dot.github.io/Ai-talent-show/"><img src="og-image.jpg" alt="Ai-talent-show: five agents build, three judges score, one winner ships." width="720"></a>

</div>

Ai-talent-show is a competitive multi-agent skill for **[OpenCode](https://opencode.ai)**, **[Claude Code](https://code.claude.com)**, and **[Codex](https://developers.openai.com/codex)**. Give one task to **five isolated candidate workers**. Then have **three independent judges** inspect the work, verify claims, and score every candidate from **0.00 to 10.00**. The highest mean wins.

> **Why bother?** One agent run is one roll of the dice, graded by the agent that made it. Ai-talent-show gives you five attempts, graded by three other agents who must show evidence.

It fits complex tasks with several valid solutions: implementation, design, architecture, writing, and open-ended problem solving. It is not for trivial lookups or one-answer tasks.

## See it work

This is a real scorecard from the [included sample run](examples/sample-run/RESULTS.md), where the skill was asked to remake the landing page:

| Rank | Candidate | Mean score |
|---:|---|---:|
| 1 | **candidate-1** | **9.26** |
| 2 | candidate-2 | 9.23 |
| 3 | candidate-5 | 9.16 |
| 4 | candidate-3 | 9.11 |
| 5 | candidate-4 | 8.54 |

The top two were only 0.03 apart, so the run flagged a close race. The report also records each judge's scores, the spread, and why the winner won. The result is something you can audit, not just a verdict.

### One agent vs Ai-talent-show

| | Ask one agent | Run Ai-talent-show |
|---|---|---|
| Attempts | One | Five, isolated from each other |
| Who checks it | Usually the agent that wrote it | Three independent judges, evidence required |
| Scoring | None, or a gut call | Weighted rubric, 0.00 to 10.00 |
| Paper trail | Chat history | Brief, candidates, judge reports, `RESULTS.md` |
| Cost | 1 agent run | 8 runs (11 for design tasks) |

More thorough costs more. Use it when the task is worth five attempts.

## Install

The installer detects which clients you have (OpenCode, Claude Code, Codex) and installs the skill and agent presets for each. If it finds none, it installs for OpenCode.

**macOS / Linux**

```bash
curl -fsSL https://m7eclaude-dot.github.io/Ai-talent-show/install.sh | bash
```

**Windows (PowerShell)**

```powershell
irm https://m7eclaude-dot.github.io/Ai-talent-show/install.ps1 | iex
```

**Pick specific clients**

```bash
# macOS / Linux: --opencode --claude --codex --all
curl -fsSL https://m7eclaude-dot.github.io/Ai-talent-show/install.sh | bash -s -- --all
```

```powershell
# Windows: save the script, then pass switches
irm https://m7eclaude-dot.github.io/Ai-talent-show/install.ps1 -OutFile install.ps1
.\install.ps1 -All    # or -OpenCode, -Claude, -Codex
```

**What gets installed**

| Client | Skill | Agents | Invoke |
|---|---|---|---|
| OpenCode | `~/.config/opencode/skills/ai-talent-show/` + `commands/ai-talent-show.md` | `~/.config/opencode/agents/talent-*.md` | `/ai-talent-show <task>` |
| Claude Code | `~/.claude/skills/ai-talent-show/` | `~/.claude/agents/talent-*.md` | `/ai-talent-show <task>` |
| Codex | `~/.agents/skills/ai-talent-show/` | `~/.codex/agents/talent-*.toml` | `$ai-talent-show <task>` |

Config folders can be changed with `OPENCODE_CONFIG_DIR`, `CLAUDE_CONFIG_DIR`, `CODEX_HOME`, `XDG_CONFIG_HOME`, or `AI_TALENT_SHOW_CODEX_SKILLS`.

The installer only downloads skill files. It does not install other tools or ask for sign-in.

**Security note:** inspect [install.ps1](install.ps1) or [install.sh](install.sh) before running a remote install command.

**Codex concurrency:** Codex runs 3 subagents at once by default. The skill queues the rest, so all 5 candidates still run. For full speed, add this to `~/.codex/config.toml`:

```toml
[agents]
max_concurrent_threads_per_session = 5
```

## Quick start

**OpenCode and Claude Code**

```text
/ai-talent-show Build a pricing page for a CLI tool. Three tiers.
```

**Codex**

```text
$ai-talent-show Build a pricing page for a CLI tool. Three tiers.
```

Natural language works too: ask your agent to use the `ai-talent-show` skill for a task.

## How it works

| Phase | What happens |
|---|---|
| 0 · Brief & isolate | Create a shared brief with an acceptance checklist, then give each candidate a separate output folder or worktree. |
| 1 · Build | Five `talent-worker` subagents solve the same task independently and verify their own work. |
| 2 · Research (conditional) | For landing-page and design-choice tasks only, three `talent-researcher` agents find a real-world reference and prepare benchmark notes. Other tasks skip this phase. |
| 3 · Judge | Three `talent-judge` subagents inspect every candidate, verify claims, and score with evidence. |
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

Ties break by median score, then minimum score, then one fresh blind judge. The run flags a close race when the top mean gap is under 0.25 and judge disagreement when a candidate's score spread is above 2.00.

### Run count

| Task type | Agent runs |
|---|---:|
| Standard task | 8 (5 workers + 3 judges) |
| Landing-page / design-choice task | 11 (5 workers + 3 researchers + 3 judges) |
| Tie-break | +1 judge |

Failed worker slots are retried once. Malformed judge output receives one format retry; a slot that still fails is recorded so the run can continue.

## Inspect the output

Run files stay under `.ai-talent-show/<run-id>/`:

- `BRIEF.md` — original task, constraints, and acceptance checklist.
- `candidate-1/` … `candidate-5/` — each candidate's isolated work.
- `research-1.md` … `research-3.md` — design reference notes, when applicable.
- `judge-1.md` … `judge-3.md` — scores and supporting evidence.
- `RESULTS.md` — ranking, mean/median/minimum/spread, and winner rationale.

Only the winner is delivered by default. Runner-up work stays in the run folder and is not merged unless requested.

The repository includes an example scorecard in [examples/sample-run/RESULTS.md](examples/sample-run/RESULTS.md).

## Included presets

- **talent-worker** — builds one candidate in its isolated output path.
- **talent-judge** — independently checks all candidates and scores with evidence.
- **talent-researcher** — prepares reference benchmarks for design tasks only.

The presets ship as Markdown files for OpenCode and Claude Code, and as TOML files for Codex.

## When to use Ai-talent-show

Use it when the task has several plausible solutions and comparison is valuable: complex builds, interface design, architecture choices, copy, strategy, or a high-effort deliverable.

Skip it for trivial lookups, single-answer math, mechanical one-file fixes, or when you already specified the exact approach. Those tasks are usually cheaper and faster with one focused agent.

## Limitations

- Judges may share blind spots with the candidate models; their opinions are not ground truth.
- Polished or verbose work can be overrated.
- Very small score gaps should be treated as noise, not proof of a meaningful quality difference.
- Isolation is workspace-level, not a security sandbox.
- Results do not replace human review, especially for high-impact or safety-critical work.

## Repository layout

| Path | Purpose |
|---|---|
| `index.html` | GitHub Pages landing page |
| `assets/` | Logo, stage art, and judge art |
| `install.ps1` / `install.sh` | Windows and macOS/Linux installers |
| `files/skills/ai-talent-show/` | Skill payload (shared by all clients) |
| `files/commands/ai-talent-show.md` | `/ai-talent-show` slash command (OpenCode) |
| `files/agents/` | Worker, judge, and researcher presets (OpenCode, Claude Code) |
| `files/codex/agents/` | Worker, judge, and researcher presets (Codex) |
| `examples/sample-run/` | Example results report |
| `CHANGELOG.md` | Release history |
| `UNINSTALL.md` | Removal instructions |

## Contributing & security

Bug reports, improvements, and documentation fixes are welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md) and follow [SECURITY.md](SECURITY.md) for vulnerability reports.

## Support the project

If Ai-talent-show saves you a rewrite, a ⭐ on this repo helps other builders find it. Ran it on something interesting? Open an issue or discussion and share what the judges picked.

## License

MIT is the default license in [LICENSE](LICENSE). Additional choose-one licensing options and their canonical terms are documented in [LICENSES.md](LICENSES.md). The options are alternatives, not cumulative requirements.
