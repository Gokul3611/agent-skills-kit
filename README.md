# agent-skills-kit

One-command installer for the **12 core AI coding skills** plus **Always-On Global Guardrails** and the **5-Step Workflow** across **Claude Code**, **Codex**, and **Antigravity (AGY)**.

## Quick Install

### macOS / Linux
```bash
curl -fsSL https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main/install.sh | bash
```

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main/install.ps1 | iex
```

## Options

| Goal | macOS / Linux | Windows PowerShell |
|---|---|---|
| One tool only (`claude`, `codex`, `agy`) | `curl -fsSL https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main/install.sh \| bash -s -- --target claude` | `& ([scriptblock]::Create((irm https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main/install.ps1))) -Target claude` |
| Update existing repos | `bash install.sh --update` | `.\install.ps1 -Update` |
| Skills only (don't touch rules files) | `bash install.sh --skip-rules` | `.\install.ps1 -SkipRules` |

## What It Installs

### Global Config Locations
| Tool | Skills Folder | Rules File |
|---|---|---|
| **Claude Code** | `~/.claude/skills/` | `~/.claude/CLAUDE.md` |
| **Codex** | `~/.codex/skills/` | `~/.codex/AGENTS.md` |
| **Antigravity (AGY)** | `~/.gemini/config/skills/` | `~/.gemini/GEMINI.md` |

Rules are wrapped in `<!-- BEGIN agent-skills-kit -->` / `<!-- END agent-skills-kit -->` markers and existing rules files are backed up to `.bak` first—so re-running is safe and idempotent.

### Included Skills (12 Core Packs)
| Skill | Upstream Repo | Role |
|---|---|---|
| `superpowers` | [obra/superpowers](https://github.com/obra/superpowers) | Stage 3 implementation workflow |
| `mattpocock-skills` | [mattpocock/skills](https://github.com/mattpocock/skills) | Stage 2 `/grill-me` stress-testing |
| `addyosmani-agent-skills` | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | Core verification + Stage 1 `/plan` & Stage 4 `/test` |
| `andrej-karpathy-skills` | [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) | Always-on minimal/surgical coding rules |
| `ponytail` | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | Always-on YAGNI / reuse-first guardrail |
| `caveman` | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | Always-on ultra-concise output |
| `everything-claude-code` | [affaan-m/ECC](https://github.com/affaan-m/ECC) | On-demand stack rules (never loaded globally) |
| `anthropic-skills` | [anthropics/skills](https://github.com/anthropics/skills) | Excel, Word, PDF, MCP, artifacts |
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Domain UI styling & palettes |
| `impeccable` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | UI audit & anti-AI-cliché polish |
| `graphify` | [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | Codebase dependency graph |
| `understand-anything` | [KnowifyLab/Understand-Anything](https://github.com/KnowifyLab/Understand-Anything) | Interactive architecture walkthrough |

All upstream repositories are cloned with `--depth 1` into `~/.agent-skills-kit/repos/` and linked into each tool's global skills folder. Credits go to each original author.

## Requirements
- `git`
- `curl` or `wget` (macOS/Linux; PowerShell uses `Invoke-WebRequest`)
