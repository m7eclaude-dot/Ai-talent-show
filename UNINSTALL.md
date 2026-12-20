# Uninstall Ai-talent-show

Delete the installed skill, command, and agent files for each client you use.

## Files installed

| Client | Files |
|---|---|
| OpenCode | `skills/ai-talent-show/`, `commands/ai-talent-show.md`, `agents/talent-worker.md`, `agents/talent-judge.md`, `agents/talent-researcher.md` |
| Claude Code | `skills/ai-talent-show/`, `agents/talent-worker.md`, `agents/talent-judge.md`, `agents/talent-researcher.md` |
| Codex | `~/.agents/skills/ai-talent-show/`, `~/.codex/agents/talent-worker.toml`, `talent-judge.toml`, `talent-researcher.toml` |

## bash / zsh

```bash
# OpenCode
oc="${OPENCODE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/opencode}"
rm -rf "$oc/skills/ai-talent-show"
rm -f "$oc/commands/ai-talent-show.md"
rm -f "$oc/agents/talent-worker.md" "$oc/agents/talent-judge.md" "$oc/agents/talent-researcher.md"

# Claude Code
cc="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
rm -rf "$cc/skills/ai-talent-show"
rm -f "$cc/agents/talent-worker.md" "$cc/agents/talent-judge.md" "$cc/agents/talent-researcher.md"

# Codex
cx="${CODEX_HOME:-$HOME/.codex}"
ck="${AI_TALENT_SHOW_CODEX_SKILLS:-$HOME/.agents/skills}"
rm -rf "$ck/ai-talent-show"
rm -f "$cx/agents/talent-worker.toml" "$cx/agents/talent-judge.toml" "$cx/agents/talent-researcher.toml"
```

## PowerShell

```powershell
# OpenCode
$oc = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } else { "$env:USERPROFILE\.config\opencode" }
Remove-Item "$oc\skills\ai-talent-show" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$oc\commands\ai-talent-show.md" -Force -ErrorAction SilentlyContinue
Remove-Item "$oc\agents\talent-worker.md","$oc\agents\talent-judge.md","$oc\agents\talent-researcher.md" -Force -ErrorAction SilentlyContinue

# Claude Code
$cc = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { "$env:USERPROFILE\.claude" }
Remove-Item "$cc\skills\ai-talent-show" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$cc\agents\talent-worker.md","$cc\agents\talent-judge.md","$cc\agents\talent-researcher.md" -Force -ErrorAction SilentlyContinue

# Codex
$cx = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { "$env:USERPROFILE\.codex" }
$ck = if ($env:AI_TALENT_SHOW_CODEX_SKILLS) { $env:AI_TALENT_SHOW_CODEX_SKILLS } else { "$env:USERPROFILE\.agents\skills" }
Remove-Item "$ck\ai-talent-show" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$cx\agents\talent-worker.toml","$cx\agents\talent-judge.toml","$cx\agents\talent-researcher.toml" -Force -ErrorAction SilentlyContinue
```

Optional:

- Run artifacts live in each workspace under `.ai-talent-show/`. Delete any you no longer need.
- If you added `max_concurrent_threads_per_session = 5` to `~/.codex/config.toml` for full speed, remove it if you no longer want it. Other Codex sessions use this setting too.

Then restart your coding agent.
