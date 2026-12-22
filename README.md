# agent-skills-kit

A cross-agent skill and workflow kit following the open **Agent Skills** standard — usable natively in **Claude Code**, **OpenAI Codex**, and **Google Antigravity (AGY)**.

No `curl | bash` scripts. No overwriting your personal config files. Install only what matches your tool.

---

## Install the Workflow Skill

### Option A — Universal (`npx skills`) — Claude Code, Codex, AGY
```bash
# Interactive (pick your agent)
npx skills add Gokul3611/agent-skills-kit

# Or target a specific agent
npx skills add Gokul3611/agent-skills-kit --agent claude-code
npx skills add Gokul3611/agent-skills-kit --agent codex
npx skills add Gokul3611/agent-skills-kit --agent antigravity
```

### Option B — Claude Code Plugin Marketplace
```bash
claude plugin marketplace add Gokul3611/agent-skills-kit
claude plugin install gokul-workflow@gokul-skills
```

### Option C — Antigravity (AGY) Plugin
```bash
agy plugin install https://github.com/Gokul3611/agent-skills-kit
agy plugin list
```
Or, if you already installed the Claude plugin above:
```bash
agy plugin import claude
```

---

## Optional: Always-On Global Rules Template

If you want the guardrails active on *every* prompt without invoking a skill, copy [`rules/CORE_RULES.md`](rules/CORE_RULES.md) into your tool's global instructions file:

| Tool | Global Rules File |
|---|---|
| **Claude Code** | `~/.claude/CLAUDE.md` |
| **Codex** | `~/.codex/AGENTS.md` |
| **Antigravity (AGY)** | `~/.gemini/GEMINI.md` |

---

## Upstream Skills Referenced by This Workflow

Install only the ones you actually use, directly from each original author:

| Skill | Stage / Role | Install Command |
|---|---|---|
| [`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills) | Core discipline + Stage 1 `/plan` & Stage 4 `/test` | `npx skills add addyosmani/agent-skills` |
| [`mattpocock/skills`](https://github.com/mattpocock/skills) | Stage 2 `/grill-me` | `npx skills add mattpocock/skills` |
| [`obra/superpowers`](https://github.com/obra/superpowers) | Stage 3 implementation & TDD | `npx skills add obra/superpowers` |
| [`multica-ai/andrej-karpathy-skills`](https://github.com/multica-ai/andrej-karpathy-skills) | Minimal/surgical coding guardrails | `npx skills add multica-ai/andrej-karpathy-skills` |
| [`DietrichGebert/ponytail`](https://github.com/DietrichGebert/ponytail) | YAGNI / reuse-first guardrail | `npx skills add DietrichGebert/ponytail` |
| [`JuliusBrussee/caveman`](https://github.com/JuliusBrussee/caveman) | Ultra-concise output mode | `npx skills add JuliusBrussee/caveman` |
| [`nextlevelbuilder/ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Stage 3 UI styling & palettes | `npx skills add nextlevelbuilder/ui-ux-pro-max-skill` |
| [`pbakaus/impeccable`](https://github.com/pbakaus/impeccable) | Stage 3 UI audit & polish | `npx skills add pbakaus/impeccable` |
| [`Graphify-Labs/graphify`](https://github.com/Graphify-Labs/graphify) | Stage 1 & 5 dependency graph | `npx skills add Graphify-Labs/graphify` |
| [`KnowifyLab/Understand-Anything`](https://github.com/KnowifyLab/Understand-Anything) | Codebase onboarding & tours | `npx skills add KnowifyLab/Understand-Anything` |
| [`anthropics/skills`](https://github.com/anthropics/skills) | Excel, Word, PDF, MCP, artifacts | `npx skills add anthropics/skills` |
| [`affaan-m/ECC`](https://github.com/affaan-m/ECC) | On-demand stack rules (don't load all globally) | `npx skills add affaan-m/ECC` |

Credits belong to each upstream author.

---

## Repository Layout
```text
agent-skills-kit/
├── .antigravity-plugin/
│   └── plugin.json          # Antigravity (AGY) plugin manifest
├── .claude-plugin/
│   ├── marketplace.json     # Claude Code plugin marketplace catalog
│   └── plugin.json          # Claude Code plugin manifest
├── .codex-plugin/
│   └── plugin.json          # OpenAI Codex plugin manifest
├── skills/
│   └── gokul-workflow/
│       └── SKILL.md         # Standard Agent Skills package
├── rules/
│   └── CORE_RULES.md        # Copy-paste global rules template
└── README.md
```
