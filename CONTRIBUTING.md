# Contributing to Ai-talent-show

Thanks for considering a contribution.

## Before opening a change

1. Read the [README](README.md) to understand the workflow and its fixed agent counts.
2. For meaningful changes, open an issue first so the scope and expected behavior are clear.
3. Keep changes focused. Avoid changing worker counts, judge counts, scoring weights, or the research-mode trigger without explaining the trade-off.

## Pull requests

Include:

- What changed and why.
- The user-visible behavior or documentation affected.
- Checks you ran (for example, `bash -n install.sh`).
- Any known limitations or follow-up work.

Keep installer behavior explicit. Do not add extra tool downloads, privilege escalation, telemetry, or credential handling without documenting the reason and asking for review.

## Client support

The skill and agents must stay aligned across OpenCode, Claude Code, and Codex:

- `files/skills/ai-talent-show/SKILL.md` is shared by all clients.
- Markdown agent presets in `files/agents/` serve OpenCode and Claude Code.
- TOML agent presets in `files/codex/agents/` serve Codex and must keep the same instructions.
- `install.sh`, `install.ps1`, `UNINSTALL.md`, the README, and the website must list the same paths and flags.

## Documentation and website

Keep install commands synchronized across the README and website. Do not add invented performance claims, user counts, benchmark wins, or testimonials. Label sample results as examples and link to the underlying report.

## License

By submitting a contribution, you agree that your contribution may be distributed under the licensing options described in [LICENSES.md](LICENSES.md), subject to any separate written agreement you make with the maintainer.
