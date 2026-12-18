# Arena — OpenCode Talent Show

Competitive multi-agent skill for OpenCode.

- **5 independent candidate subagents** solve one shared brief in isolation.
- **3 independent judges** verify claims and score every candidate `0.00` to `10.00` with two decimals using a weighted rubric.
- **Highest mean wins.** Tie-break: median → minimum → fresh blind judge.
- **Design benchmark mode only** for landing-page or design-choice tasks: 3 researcher subagents find a big successful real-world work online for judges to compare against.
- **Slash command:** `/arena <task>`.

GitHub Pages: https://m7eclaude-dot.github.io/opencode-talent-show/

## Install

Windows (PowerShell):

```powershell
irm https://m7eclaude-dot.github.io/opencode-talent-show/install.ps1 | iex
```

macOS / Linux:

```bash
curl -fsSL https://m7eclaude-dot.github.io/opencode-talent-show/install.sh | bash
```

Installer installs:

- `skills/arena/SKILL.md` + `README.md`
- `commands/arena.md` → `/arena <task>`
- `agents/arena-worker.md`, `arena-judge.md`, `arena-researcher.md`
- GitHub CLI (`gh`) when missing (winget / brew / apt / dnf / release binary)
- Prints a `gh auth login` hint when not authenticated; never forces login
- Falls back to raw GitHub URLs if Pages download fails

Config dir: `~/.config/opencode` (Windows: `%USERPROFILE%\.config\opencode`), or `OPENCODE_CONFIG_DIR` / `XDG_CONFIG_HOME`.

## Usage

```text
/arena Build a pricing page for a CLI tool. Three tiers.
```

Or natural language: "use the arena skill on ...".

All run files go under `.arena/<run-id>/`: `BRIEF.md`, `candidate-1..5/`, optional `research-1..3.md`, `judge-1..3.md`, `RESULTS.md`.

## Scoring

| Criterion | Weight |
|---|---|
| Requirements & correctness | 35% |
| Completeness | 20% |
| Craft & quality | 25% |
| Robustness | 10% |
| Evidence & verification | 10% |

Scale anchors: 9.00–10.00 exceptional · 7.00–8.99 strong · 5.00–6.99 acceptable · 3.00–4.99 weak · 0.00–2.99 broken.

## Repo layout

- `index.html` — self-contained GitHub Pages site
- `install.ps1` — Windows installer
- `install.sh` — macOS/Linux installer
- `files/skills/arena/` — skill payload served to installer
- `files/commands/arena.md` — slash command payload
- `files/agents/arena-*.md` — agent preset payloads
- `.nojekyll` — serve files raw on Pages

Local dev copy installed at `C:\Users\Ster\.config\opencode\`.

## Publish

Repo: `m7eclaude-dot/opencode-talent-show`, branch `main`, Pages from root.
