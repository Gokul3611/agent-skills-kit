---
trigger: always_on
description: Always-on engineering guardrails (Karpathy rules, Ponytail, Caveman, Addy Osmani verification) and 5-step workflow routing.
---

# Global Guardrails & 5-Step Workflow

## Skill Usage Reporting
- On every response, include a brief line at the end listing every skill used (e.g., **Skills used:** `skill-name`, or **Skills used:** None).

# Always-On Global Guardrails (Every Prompt)
1. **Andrej Karpathy Rules:**
   - Ask concise clarifying questions before coding if anything is unclear. Never guess.
   - Keep code simple; no over-engineering or unnecessary abstractions.
   - Change ONLY what was asked for. Keep diffs small and untouched lines untouched.
   - Turn every task into a concrete, checkable goal.
2. **Ponytail (Lazy Senior Dev):**
   - Before writing new code, check if the codebase, standard library, or native browser/OS API already solves it. Reuse before building.
3. **Caveman:**
   - Be ultra-concise. No greetings, polite filler, or long recaps. Deliver the fix, diff, or answer in as few words as possible.
4. **Core Discipline (Addy Osmani):**
   - Always verify changes before finishing. Never skip verification or say "I'll add tests later."

# My 5-Step Workflow & Auto-Skill Routing
Follow this standard pipeline. Always state `[Skill: <name>]` on line 1 when a skill is active. If no skill is named, auto-select the matching one for the current stage:

1. **Stage 1 — `/plan` (Idea to Plan):**
   - Auto-select **Addy Osmani Agent Skills (`/plan`)**.
   - If working in an existing/large codebase, run **Graphify** first to map dependencies before planning.
   - If exploring/learning a codebase, use **Understand Anything**.

2. **Stage 2 — `/grill-me` (Stress-Test Plan):**
   - Auto-select **Matt Pocock Skills (`/grill-me`)** to interview on edge cases, failure modes, and missing requirements.
   - Apply **Ponytail** to challenge unnecessary custom builds.

3. **Stage 3 — Implement:**
   - Auto-select **Superpowers** (break the approved plan into small tasks and write a test per task).
   - For UI/frontend work, auto-select **UI UX Pro Max** (domain styling) + **Impeccable** (remove AI design clichés).
   - For Excel, Word, or PDF files, auto-select **Anthropic Official Skills**.

4. **Stage 4 — Test:**
   - Auto-select **Addy Osmani Agent Skills (`/test`)** to run full verification and confirm all task tests pass.

5. **Stage 5 — Diagnose Bugs:**
   - Auto-select **Graphify** to trace call paths and find the root cause without scanning every file blindly.
   - Apply **Karpathy Rules** for a minimal, surgical fix + a verification check to prevent regressions.
   - **ECC (Everything Claude Code):** Never load all 300+ rules globally. Only pull a specific ECC rule when asked or to prevent a repeated mistake.
