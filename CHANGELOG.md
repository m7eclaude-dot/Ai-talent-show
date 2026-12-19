# Changelog

All notable changes to Arena are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [Semantic Versioning](https://semver.org/).

## [1.0.0] - 2026-12-19

### Added

- `arena` skill: 5 isolated candidate workers, 3 independent decimal judges (0.00–10.00, two decimals), weighted rubric (correctness 35, completeness 20, craft 25, robustness 10, evidence 10).
- Conditional design benchmark mode: 3 `arena-researcher` subagents only for landing-page or design-choice tasks.
- `/arena <task>` slash command.
- Agent presets: `arena-worker`, `arena-judge`, `arena-researcher`.
- One-command installers for Windows (PowerShell) and macOS/Linux (bash), including GitHub CLI setup and uninstall docs.
- Documentation site with a real Arena run tally, worked scoring example, cost counts, limitations, and troubleshooting.

### Notes

- Tie-break: median, then minimum, then one fresh blind judge.
- Close races (< 0.25 mean gap) and judge spread (> 2.00) are flagged in `RESULTS.md`.
