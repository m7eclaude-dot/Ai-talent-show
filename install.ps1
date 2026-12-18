# Arena (OpenCode Talent Show) installer for Windows
# Usage: irm https://m7eclaude-dot.github.io/opencode-talent-show/install.ps1 | iex

function Install-Arena {
    $ErrorActionPreference = 'Stop'

    $pagesBase = 'https://m7eclaude-dot.github.io/opencode-talent-show/files'
    $rawBase = 'https://raw.githubusercontent.com/m7eclaude-dot/opencode-talent-show/main/files'
    $files = @(
        'skills/arena/SKILL.md',
        'skills/arena/README.md',
        'commands/arena.md',
        'agents/arena-worker.md',
        'agents/arena-judge.md',
        'agents/arena-researcher.md'
    )

    if ($env:OPENCODE_CONFIG_DIR) {
        $configDir = $env:OPENCODE_CONFIG_DIR
    } elseif (Test-Path (Join-Path $env:USERPROFILE '.config\opencode')) {
        $configDir = Join-Path $env:USERPROFILE '.config\opencode'
    } elseif ($env:XDG_CONFIG_HOME) {
        $configDir = Join-Path $env:XDG_CONFIG_HOME 'opencode'
    } else {
        $configDir = Join-Path $env:USERPROFILE '.config\opencode'
    }

    Write-Host "Installing Arena into $configDir"
    $utf8 = New-Object System.Text.UTF8Encoding($false)

    foreach ($rel in $files) {
        $dest = Join-Path $configDir ($rel -replace '/', '\')
        $parent = Split-Path -Parent $dest
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }

        $text = $null
        foreach ($base in @($pagesBase, $rawBase)) {
            try {
                $resp = Invoke-WebRequest -Uri ($base + '/' + $rel) -UseBasicParsing -TimeoutSec 30
                $content = $resp.Content
                if ($content -is [byte[]]) {
                    $text = [System.Text.Encoding]::UTF8.GetString($content)
                } else {
                    $text = [string]$content
                }
                break
            } catch {
                $text = $null
            }
        }
        if ($null -eq $text) {
            throw "Failed to download $rel from $pagesBase or $rawBase"
        }
        [System.IO.File]::WriteAllText($dest, $text, $utf8)
        Write-Host "  ok $rel"
    }

    # GitHub CLI
    $gh = $null
    $cmd = Get-Command gh -ErrorAction SilentlyContinue
    if ($cmd) {
        $gh = $cmd.Source
    } elseif (Test-Path (Join-Path $env:ProgramFiles 'GitHub CLI\gh.exe')) {
        $gh = Join-Path $env:ProgramFiles 'GitHub CLI\gh.exe'
    }

    if (-not $gh) {
        if (Get-Command winget -ErrorAction SilentlyContinue) {
            Write-Host 'Installing GitHub CLI (gh)...'
            winget install --id GitHub.cli -e --accept-source-agreements --accept-package-agreements --silent --disable-interactivity | Out-Null
            if (Test-Path (Join-Path $env:ProgramFiles 'GitHub CLI\gh.exe')) {
                $gh = Join-Path $env:ProgramFiles 'GitHub CLI\gh.exe'
            }
        } else {
            Write-Warning 'winget not found. Install gh manually from https://cli.github.com/'
        }
    }

    if ($gh) {
        $ghCmd = Get-Command gh -ErrorAction SilentlyContinue
        $ghPath = if ($ghCmd) { $ghCmd.Source } else { $gh }
        try {
            & $ghPath auth status *> $null
            if ($LASTEXITCODE -eq 0) {
                Write-Host 'GitHub CLI ready and logged in.'
            } else {
                Write-Host "GitHub CLI ready. Run 'gh auth login' when you need GitHub access."
            }
        } catch {
            Write-Host "GitHub CLI ready. Run 'gh auth login' when you need GitHub access."
        }
    }

    Write-Host ''
    Write-Host 'Done. Use: /arena <task>'
}

Install-Arena
