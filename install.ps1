# Ai-talent-show installer for Windows
#
# Auto-detect clients:
#   irm https://m7eclaude-dot.github.io/Ai-talent-show/install.ps1 | iex
#
# Pick clients:
#   irm https://m7eclaude-dot.github.io/Ai-talent-show/install.ps1 -OutFile install.ps1
#   .\install.ps1 -All
#   .\install.ps1 -Claude -Codex
#
# Switches: -OpenCode -Claude -Codex -All
# Env overrides:
#   AI_TALENT_SHOW_BASE_URL      source for skill files
#   OPENCODE_CONFIG_DIR          OpenCode config dir
#   CLAUDE_CONFIG_DIR            Claude Code config dir
#   CODEX_HOME                   Codex config dir
#   AI_TALENT_SHOW_CODEX_SKILLS  Codex skills dir (default ~/.agents/skills)

function Install-AiTalentShow {
    param(
        [switch]$OpenCode,
        [switch]$Claude,
        [switch]$Codex,
        [switch]$All
    )

    $ErrorActionPreference = 'Stop'

    if ($All) {
        $OpenCode = $true
        $Claude = $true
        $Codex = $true
    }

    $pagesBase = if ($env:AI_TALENT_SHOW_BASE_URL) { $env:AI_TALENT_SHOW_BASE_URL.TrimEnd('/') } else { 'https://m7eclaude-dot.github.io/Ai-talent-show/files' }
    $rawBase = 'https://raw.githubusercontent.com/m7eclaude-dot/Ai-talent-show/main/files'

    $skillFiles = @(
        'skills/ai-talent-show/SKILL.md',
        'skills/ai-talent-show/README.md'
    )
    $mdAgentFiles = @(
        'agents/talent-worker.md',
        'agents/talent-judge.md',
        'agents/talent-researcher.md'
    )
    $tomlAgentFiles = @(
        'codex/agents/talent-worker.toml',
        'codex/agents/talent-judge.toml',
        'codex/agents/talent-researcher.toml'
    )

    $profile = $env:USERPROFILE
    $opencodeDir = if ($env:OPENCODE_CONFIG_DIR) {
        $env:OPENCODE_CONFIG_DIR
    } elseif ($env:XDG_CONFIG_HOME) {
        Join-Path $env:XDG_CONFIG_HOME 'opencode'
    } else {
        Join-Path $profile '.config\opencode'
    }
    $claudeDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $profile '.claude' }
    $codexDir = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $profile '.codex' }
    $codexSkills = if ($env:AI_TALENT_SHOW_CODEX_SKILLS) { $env:AI_TALENT_SHOW_CODEX_SKILLS } else { Join-Path $profile '.agents\skills' }

    $explicit = $OpenCode -or $Claude -or $Codex
    if (-not $explicit) {
        if ($env:OPENCODE_CONFIG_DIR -or (Test-Path $opencodeDir) -or (Get-Command opencode -ErrorAction SilentlyContinue)) { $OpenCode = $true }
        if ($env:CLAUDE_CONFIG_DIR -or (Test-Path $claudeDir) -or (Get-Command claude -ErrorAction SilentlyContinue)) { $Claude = $true }
        if ($env:CODEX_HOME -or (Test-Path $codexDir) -or (Get-Command codex -ErrorAction SilentlyContinue)) { $Codex = $true }
        if (-not ($OpenCode -or $Claude -or $Codex)) {
            Write-Host 'No OpenCode, Claude Code, or Codex install found. Defaulting to OpenCode.'
            Write-Host 'Use -Claude or -Codex to pick another client.'
            $OpenCode = $true
        }
    }

    $utf8 = New-Object System.Text.UTF8Encoding($false)

    function Get-RemoteFile {
        param([string]$Rel)
        foreach ($base in @($pagesBase, $rawBase)) {
            try {
                $resp = Invoke-WebRequest -Uri ($base + '/' + $Rel) -UseBasicParsing -TimeoutSec 30
                $content = $resp.Content
                if ($content -is [byte[]]) {
                    return [System.Text.Encoding]::UTF8.GetString($content)
                }
                return [string]$content
            } catch {
                continue
            }
        }
        throw "Failed to download $Rel from $pagesBase or $rawBase"
    }

    function Save-RemoteFile {
        param([string]$Rel, [string]$Dest)
        $parent = Split-Path -Parent $Dest
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        $text = Get-RemoteFile -Rel $Rel
        [System.IO.File]::WriteAllText($Dest, $text, $utf8)
    }

    Write-Host 'Ai-talent-show installer'
    Write-Host ''

    if ($OpenCode) {
        Write-Host "Installing for OpenCode into $opencodeDir"
        foreach ($rel in @($skillFiles + $mdAgentFiles + @('commands/ai-talent-show.md'))) {
            $dest = Join-Path $opencodeDir ($rel -replace '/', '\')
            Save-RemoteFile -Rel $rel -Dest $dest
            Write-Host "  ok $rel"
        }
        Write-Host ''
    }

    if ($Claude) {
        Write-Host "Installing for Claude Code into $claudeDir"
        foreach ($rel in @($skillFiles + $mdAgentFiles)) {
            $dest = Join-Path $claudeDir ($rel -replace '/', '\')
            Save-RemoteFile -Rel $rel -Dest $dest
            Write-Host "  ok $rel"
        }
        Write-Host ''
    }

    if ($Codex) {
        Write-Host "Installing for Codex (skills: $(Join-Path $codexSkills 'ai-talent-show'), agents: $(Join-Path $codexDir 'agents'))"
        foreach ($rel in $skillFiles) {
            $name = Split-Path -Leaf $rel
            $dest = Join-Path (Join-Path $codexSkills 'ai-talent-show') $name
            Save-RemoteFile -Rel $rel -Dest $dest
            Write-Host "  ok ai-talent-show/$name"
        }
        foreach ($rel in $tomlAgentFiles) {
            $name = Split-Path -Leaf $rel
            $dest = Join-Path (Join-Path $codexDir 'agents') $name
            Save-RemoteFile -Rel $rel -Dest $dest
            Write-Host "  ok agents/$name"
        }
        $codexCfg = Join-Path $codexDir 'config.toml'
        $hasLimit = (Test-Path $codexCfg) -and ((Get-Content $codexCfg -Raw -ErrorAction SilentlyContinue) -match 'max_concurrent_threads_per_session')
        if (-not $hasLimit) {
            Write-Host ''
            Write-Host '  Note: Codex runs 3 subagents at once by default. The skill queues the rest,'
            Write-Host '  so all 5 candidates still run. For full speed, add to config.toml:'
            Write-Host '    [agents]'
            Write-Host '    max_concurrent_threads_per_session = 5'
        }
        Write-Host ''
    }

    Write-Host 'Done.'
    if ($OpenCode) { Write-Host '  OpenCode:    /ai-talent-show <task>' }
    if ($Claude) { Write-Host '  Claude Code: /ai-talent-show <task>' }
    if ($Codex) { Write-Host '  Codex:       $ai-talent-show <task>' }
}

Install-AiTalentShow
