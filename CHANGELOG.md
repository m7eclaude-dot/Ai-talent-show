# Changelog

All notable changes to Ai-talent-show are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [Semantic Versioning](https://semver.org/).

## [2.0.0] - 2026-12-20

The project is renamed from Arena / OpenCode Talent Show to **Ai-talent-show** and now works in three coding agents.

### Added

- Claude Code support: personal skill at `~/.claude/skills/ai-talent-show/` and subagents at `~/.claude/agents/talent-*.md`.
- Codex support: skill at `~/.agents/skills/ai-talent-show/` and TOML subagents at `~/.codex/agents/talent-*.toml`.
- Client playbook in `SKILL.md` with per-client invoke and subagent notes, including Codex concurrency limits.
- Installer flags `--opencode`, `--claude`, `--codex`, `--all` (`-OpenCode`, `-Claude`, `-Codex`, `-All` on PowerShell). With no flags, installers detect installed clients.
- Env overrides `AI_TALENT_SHOW_BASE_URL`, `CLAUDE_CONFIG_DIR`, `CODEX_HOME`, and `AI_TALENT_SHOW_CODEX_SKILLS`.
- Generated logo (`assets/logo.png`), stage art (`assets/hero.jpg`), judge art (`assets/judges.jpg`), and new share image (`og-image.jpg`).
- Validation workflow checks TOML presets, Markdown agent frontmatter, and site assets.

### Changed

- Brand and skill name: `arena` -> `ai-talent-show`. Command: `/arena` -> `/ai-talent-show`. Agents: `arena-*` -> `talent-*`.
- Run directory: `.arena/<run-id>/` -> `.ai-talent-show/<run-id>/`.
- Repository moved to `m7eclaude-dot/Ai-talent-show`; site URL is now `https://m7eclaude-dot.github.io/Ai-talent-show/`.
- Rebuilt the landing page with a code theme, binary rain background, tool support section, generated art, and per-client install instructions.
- Installers no longer install GitHub CLI (`gh`); they only download skill files.

### Removed

- Old `files/skills/arena/`, `files/commands/arena.md`, and `files/agents/arena-*.md` paths.
- Old `og-image.png` and `og-image.svg`.

## [1.0.0] - 2026-12-19

### Added

- `arena` skill: 5 isolated candidate workers, 3 independent decimal judges (0.00–10.00, two decimals), weighted rubric (correctness 35, completeness 20, craft 25, robustness 10, evidence 10).
- Conditional design benchmark mode: 3 `arena-researcher` subagents only for landing-page or design-choice tasks.
- `/arena <task>` slash command.
- Agent presets: `arena-worker`, `arena-judge`, `arena-researcher`.
- One-command installers for Windows (PowerShell) and macOS/Linux (bash), uninstall docs, and a documentation site with a real run tally, worked scoring example, cost counts, and limitations.

### Notes

- Tie-break: median, then minimum, then one fresh blind judge.
- Close races (< 0.25 mean gap) and judge spread (> 2.00) are flagged in `RESULTS.md`.
