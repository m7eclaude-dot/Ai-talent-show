<div align="center">

# Arena

**OpenCode Talent Show** · 5 candidates build · 3 judges score · highest decimal wins

[![Site](https://img.shields.io/badge/site-m7eclaude-dot.github.io%2Fopencode--talent--show-c8f560?style=flat-square)](https://m7eclaude-dot.github.io/opencode-talent-show/)
[![OpenCode](https://img.shields.io/badge/for-OpenCode-62d8f7?style=flat-square)](https://opencode.ai)
[![License](https://img.shields.io/badge/license-MIT-93a0b4?style=flat-square)](#license)

</div>

A competitive multi-agent skill for [OpenCode](https://opencode.ai). One brief goes to **5 independent candidate subagents**. **3 independent judges** verify and score every candidate from **0.00 to 10.00** with two decimals. The highest mean wins.

Built for complex problems and problems with many valid solutions. For landing-page or design-choice tasks, 3 researcher subagents also benchmark candidates against a big, successful real-world work found online.

**Live site & docs:** https://m7eclaude-dot.github.io/opencode-talent-show/

## Install

Windows (PowerShell):

```powershell
irm https://m7eclaude-dot.github.io/opencode-talent-show/install.ps1 | iex
```

macOS / Linux:

```bash
curl -fsSL https://m7eclaude-dot.github.io/opencode-talent-show/install.sh | bash
```

The installer places the skill, the `/arena` command, and 3 agent presets in your OpenCode config, and installs **GitHub CLI (`gh`)** when missing (winget / brew / apt / dnf / release binary). It prints a `gh auth login` hint when needed and never forces login. Falls back to raw GitHub URLs if the Pages download fails.

Config dir: `~/.config/opencode` (Windows: `%USERPROFILE%\.config\opencode`), or `OPENCODE_CONFIG_DIR` / `XDG_CONFIG_HOME`.

## Usage

```text
/arena Build a pricing page for a CLI tool. Three tiers.
```

Natural language works too: "use the arena skill on ...".

All run files stay under `.arena/<run-id>/`: `BRIEF.md`, `candidate-1..5/`, optional `research-1..3.md`, `judge-1..3.md`, `RESULTS.md`. Only the winner is delivered unless you ask to merge runner-ups.

## How it runs

| Phase | What happens |
|---|---|
| 0 · Brief | Shared `BRIEF.md` with acceptance checklist; each candidate gets an isolated output path or worktree |
| 1 · Build | 5 `arena-worker` subagents solve the same brief in parallel, verify their own work |
| 2 · Research | 3 `arena-researcher` subagents, **only** for landing-page or design-choice tasks: find a successful real-world reference and digest comparable criteria |
| 3 · Judge | 3 independent `arena-judge` subagents inspect all candidates, verify claims, score `X.XX/10` with cited evidence |
| 4 · Tally | Mean per candidate; winner delivered; `RESULTS.md` archives the table |

## Scoring

| Criterion | Weight |
|---|---|
| Requirements & correctness | 35% |
| Completeness | 20% |
| Craft & quality | 25% |
| Robustness | 10% |
| Evidence & verification | 10% |

Anchors: `9.00–10.00` exceptional · `7.00–8.99` strong · `5.00–6.99` acceptable · `3.00–4.99` weak · `0.00–2.99` broken. Ties break by median, then minimum, then one fresh blind judge.

Example tally from a real run (this site's own redesign):

| Rank | Candidate | J1 | J2 | J3 | Mean |
|---|---|---|---|---|---|
| 1 | candidate-1 | 9.46 | 9.13 | 9.20 | **9.26** |
| 2 | candidate-2 | 9.48 | 9.06 | 9.15 | 9.23 |
| 3 | candidate-5 | 9.47 | 8.91 | 9.10 | 9.16 |
| 4 | candidate-3 | 9.56 | 8.87 | 8.89 | 9.11 |
| 5 | candidate-4 | 8.93 | 8.33 | 8.35 | 8.54 |

## Repo layout

| Path | What |
|---|---|
| `index.html` | Self-contained GitHub Pages site |
| `install.ps1` / `install.sh` | Windows / macOS+Linux installers |
| `files/skills/arena/` | Skill payload downloaded by the installer |
| `files/commands/arena.md` | `/arena` slash command payload |
| `files/agents/arena-*.md` | Agent preset payloads: worker, judge, researcher |

## License

MIT
