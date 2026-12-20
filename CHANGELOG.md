# Changelog

All notable changes to Arena are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Refreshed, responsive product landing page with clearer installation paths and a more direct explanation of Arena's workflow.
- Contribution and security reporting guidance.
- Explicit choose-one license policy and canonical references for the alternative license texts.

- Landing page: copy-ready install command in the hero, a one-agent-vs-Arena comparison table, richer social-share metadata, and FAQ structured data for search results.
- README: preview banner, a "See it work" section with a real scorecard, and a comparison table.

### Changed

- Landing page hero scorecard now shows the task the sample run actually ran, labeled as a sample run.
- Reworked the README around the user journey: understand, install, run, inspect, and contribute.
- Clarified that MIT is the default license and the alternatives are not cumulative.

### Fixed

- Replaced truncated Apache-2.0 and GPL-3.0 placeholder text with clear reference notices to the canonical full license documents.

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
