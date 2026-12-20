# Ai-talent-show

Competitive multi-solution skill for OpenCode, Claude Code, and Codex.

- 5 independent candidate subagents solve one shared brief in isolation.
- 3 independent judges verify claims and score every candidate `0.00` to
  `10.00` with two decimals using a weighted rubric.
- Highest mean wins. Tie-break: median, then minimum, then fresh blind judge.
- Landing-page or design-choice tasks only: 3 researcher subagents find a big
  successful real-world reference online for judges to benchmark against.
- All run files live in `.ai-talent-show/<run-id>/` with `BRIEF.md`,
  `judge-<n>.md`, optional `research-<n>.md`, and `RESULTS.md`.

## Files

- `skills/ai-talent-show/SKILL.md` - full workflow, rubric, tally rules,
  guardrails, client playbook
- `skills/ai-talent-show/README.md` - this file
- `agents/talent-worker.md` - candidate preset, spawned 5x (OpenCode, Claude Code)
- `agents/talent-judge.md` - judge preset, spawned 3x (OpenCode, Claude Code)
- `agents/talent-researcher.md` - design benchmark preset, 3x conditional
  (OpenCode, Claude Code)
- `commands/ai-talent-show.md` - `/ai-talent-show <task>` slash command (OpenCode)
- `codex/agents/talent-*.toml` - Codex subagent presets

## Install locations

| Client | Skill | Agents | Command |
|---|---|---|---|
| OpenCode | `~/.config/opencode/skills/ai-talent-show/` | `~/.config/opencode/agents/talent-*.md` | `~/.config/opencode/commands/ai-talent-show.md` |
| Claude Code | `~/.claude/skills/ai-talent-show/` | `~/.claude/agents/talent-*.md` | skill name `/ai-talent-show` |
| Codex | `~/.agents/skills/ai-talent-show/` | `~/.codex/agents/talent-*.toml` | `$ai-talent-show <task>` |

## Invoke

- OpenCode: `/ai-talent-show <task>` or "use the ai-talent-show skill on ..."
- Claude Code: `/ai-talent-show <task>`
- Codex: `$ai-talent-show <task>` or pick it in `/skills`
