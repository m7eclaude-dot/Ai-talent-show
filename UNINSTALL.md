# Uninstall Arena

Delete exactly these files from your OpenCode config dir
(`~/.config/opencode`, Windows: `%USERPROFILE%\.config\opencode`, or
`OPENCODE_CONFIG_DIR` / `XDG_CONFIG_HOME`):

```text
skills/arena/SKILL.md
skills/arena/README.md
commands/arena.md
agents/arena-worker.md
agents/arena-judge.md
agents/arena-researcher.md
```

PowerShell:

```powershell
$cfg = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } else { "$env:USERPROFILE\.config\opencode" }
Remove-Item "$cfg\skills\arena" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$cfg\commands\arena.md" -Force -ErrorAction SilentlyContinue
Remove-Item "$cfg\agents\arena-worker.md","$cfg\agents\arena-judge.md","$cfg\agents\arena-researcher.md" -Force -ErrorAction SilentlyContinue
```

bash / zsh:

```bash
cfg="${OPENCODE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/opencode}"
rm -rf "$cfg/skills/arena"
rm -f "$cfg/commands/arena.md"
rm -f "$cfg/agents/arena-worker.md" "$cfg/agents/arena-judge.md" "$cfg/agents/arena-researcher.md"
```

Optional:

- Run artifacts live in each workspace under `.arena/`. Delete any you no longer need.
- The installer may have installed GitHub CLI (`gh`). It is a shared tool, so it is left installed. Remove it yourself if you want (`winget uninstall GitHub.cli`, `brew uninstall gh`, `sudo apt remove gh`, ...).

Then restart OpenCode.
