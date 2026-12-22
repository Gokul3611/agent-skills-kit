# agent-skills-kit

A cross-agent engineering workflow and guardrail kit built on the open **Agent Skills** standard. Works natively with **Claude Code**, **OpenAI Codex**, and **Google Antigravity (AGY)**.

- **No shell installers** (`curl | bash` / `irm | iex`)
- **No silent config edits** — your `CLAUDE.md`, `AGENTS.md`, and `GEMINI.md` stay untouched unless you copy the template yourself
- **Standard manifests** — validated against both `claude plugin validate` and `agy plugin validate --strict`

---

## Quick Start

Choose the install method that matches your tool.

### Universal (`npx skills`) — Claude Code, Codex, AGY
```bash
# Interactive (pick your tool)
npx skills add Gokul3611/agent-skills-kit

# Or target a specific agent directly
npx skills add Gokul3611/agent-skills-kit --agent claude-code
npx skills add Gokul3611/agent-skills-kit --agent codex
npx skills add Gokul3611/agent-skills-kit --agent antigravity
```

Add `-g` to install globally (user-level) instead of into the current project.

### Claude Code Plugin Marketplace
```bash
claude plugin marketplace add Gokul3611/agent-skills-kit
claude plugin install gokul-workflow@gokul-skills
```

### Antigravity (AGY) Native Plugin
```bash
agy plugin install https://github.com/Gokul3611/agent-skills-kit
agy plugin list
```

Already installed via Claude Code? You can also import it directly:
```bash
agy plugin import claude
```

---

## How the Workflow Works

The `gokul-workflow` skill combines **4 always-on guardrails** with a **5-step development pipeline**.

### Always-On Guardrails
| Guardrail | Behavior |
|---|---|
| **Andrej Karpathy Rules** | Ask before guessing · keep code simple · minimal diffs · checkable goals |
| **Ponytail (Lazy Senior Dev)** | Reuse codebase, stdlib, or native OS/browser APIs before building custom code |
| **Caveman Output** | Ultra-concise replies — no greetings, filler, or long recaps |
| **Core Discipline (Addy Osmani)** | Verify every change (tests, build, or output check) before finishing |

### 5-Step Pipeline
When a skill is active, the agent states `[Skill: <name>]` on line 1.

| Stage | Trigger / Goal | Skill Used |
|---|---|---|
| **1. Plan** | `/plan` — Idea to concrete plan | `addyosmani/agent-skills` · `Graphify` (large repos) · `Understand Anything` (explore) |
| **2. Stress-Test** | `/grill-me` — Catch edge cases before coding | `mattpocock/skills` + Ponytail filter |
| **3. Implement** | Small tasks with a test per task | `obra/superpowers` · `ui-ux-pro-max` + `impeccable` (UI) · `anthropics/skills` (docs) |
| **4. Test** | `/test` — Full verification pass | `addyosmani/agent-skills` |
| **5. Diagnose Bugs** | Root cause + minimal regression-tested fix | `Graphify` + Karpathy rules · `ECC` (single rule on demand only) |

---

## Optional: Always-On Global Rules

`rules/CORE_RULES.md` ships with `trigger: always_on` frontmatter for Antigravity native plugin loading. To apply the same rules globally in Claude Code or Codex, copy [`rules/CORE_RULES.md`](rules/CORE_RULES.md) into:

| Tool | Global Rules Path |
|---|---|
| **Claude Code** | `~/.claude/CLAUDE.md` |
| **Codex** | `~/.codex/AGENTS.md` |
| **Antigravity (AGY)** | `~/.gemini/GEMINI.md` |

---

## Upstream Skills Referenced

Install only the skills you need directly from each author:

| Repository | Stage / Role | Install |
|---|---|---|
| [`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills) | Core discipline, `/plan`, `/test` | `npx skills add addyosmani/agent-skills` |
| [`mattpocock/skills`](https://github.com/mattpocock/skills) | `/grill-me` stress-testing | `npx skills add mattpocock/skills` |
| [`obra/superpowers`](https://github.com/obra/superpowers) | Stage 3 implementation & TDD | `npx skills add obra/superpowers` |
| [`multica-ai/andrej-karpathy-skills`](https://github.com/multica-ai/andrej-karpathy-skills) | Minimal/surgical coding guardrails | `npx skills add multica-ai/andrej-karpathy-skills` |
| [`DietrichGebert/ponytail`](https://github.com/DietrichGebert/ponytail) | YAGNI / reuse-first guardrail | `npx skills add DietrichGebert/ponytail` |
| [`JuliusBrussee/caveman`](https://github.com/JuliusBrussee/caveman) | Ultra-concise output mode | `npx skills add JuliusBrussee/caveman` |
| [`nextlevelbuilder/ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | UI styling & design palettes | `npx skills add nextlevelbuilder/ui-ux-pro-max-skill` |
| [`pbakaus/impeccable`](https://github.com/pbakaus/impeccable) | UI audit & anti-AI-cliché polish | `npx skills add pbakaus/impeccable` |
| [`Graphify-Labs/graphify`](https://github.com/Graphify-Labs/graphify) | Codebase dependency graph | `npx skills add Graphify-Labs/graphify` |
| [`KnowifyLab/Understand-Anything`](https://github.com/KnowifyLab/Understand-Anything) | Interactive architecture walkthrough | `npx skills add KnowifyLab/Understand-Anything` |
| [`anthropics/skills`](https://github.com/anthropics/skills) | Excel, Word, PDF, MCP, artifacts | `npx skills add anthropics/skills` |
| [`affaan-m/ECC`](https://github.com/affaan-m/ECC) | On-demand stack rules (never load all globally) | `npx skills add affaan-m/ECC` |

All credits belong to the respective upstream authors.

---

## Repository Structure

```text
agent-skills-kit/
├── .antigravity-plugin/
│   └── plugin.json          # Antigravity (AGY) native plugin manifest
├── .claude-plugin/
│   ├── marketplace.json     # Claude Code plugin marketplace catalog
│   └── plugin.json          # Claude Code plugin manifest
├── .codex-plugin/
│   └── plugin.json          # OpenAI Codex plugin manifest
├── skills/
│   └── gokul-workflow/
│       └── SKILL.md         # Cross-agent skill (Agent Skills standard)
├── rules/
│   └── CORE_RULES.md        # Optional always-on rules template
└── README.md
```

---

## Verification Status

| Check | Status |
|---|---|
| `npx skills add Gokul3611/agent-skills-kit --list` | Passed (`gokul-workflow` discovered) |
| `claude plugin validate .` | Passed |
| `agy plugin validate --strict .` | Passed (`skills 1 · rules 1`) |
| `.codex-plugin/plugin.json` | Valid JSON (not yet tested with `codex` CLI) |

---

## Reporting Issues & Feedback

Hit a bug, install error, or compatibility issue on Claude Code, Codex, or Antigravity? Please open an issue on GitHub:

**[Open an Issue →](https://github.com/Gokul3611/agent-skills-kit/issues)**

Include:
1. **Tool & version** (e.g., `claude --version`, `agy --version`, or `codex --version`)
2. **OS & shell** (macOS, Linux, or Windows PowerShell)
3. **Exact command** you ran
4. **Full error output**

PRs and suggestions for improving compatibility across tools are welcome.
