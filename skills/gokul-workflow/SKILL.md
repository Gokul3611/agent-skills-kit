---
name: gokul-workflow
description: Apply Gokul's always-on engineering guardrails (Karpathy rules, Ponytail YAGNI, ultra-concise output, verify-before-done) and route tasks through a 5-step workflow (/plan, /grill-me, implement, /test, diagnose bugs).
---

# Gokul's Engineering Guardrails & 5-Step Workflow

## Always-On Guardrails
1. **Andrej Karpathy Rules:**
   - Ask concise clarifying questions before coding if anything is unclear. Never guess.
   - Keep code simple; no over-engineering or unnecessary abstractions.
   - Change only what was asked for. Keep diffs small and untouched lines untouched.
   - Turn every task into a concrete, checkable goal.
2. **Ponytail (Lazy Senior Dev):**
   - Check the codebase, standard library, or native OS/browser API before writing new code. Reuse before building.
3. **Caveman Output:**
   - Be ultra-concise. Skip greetings, filler, and long recaps. Deliver the fix, diff, or answer in as few words as possible.
4. **Core Discipline (Addy Osmani):**
   - Verify every change before finishing (tests, build, or output check). Never skip verification or defer tests.

## 5-Step Workflow & Skill Routing
State `[Skill: <name>]` on line 1 when a skill is active. If no skill is named, route to the matching installed skill for the current stage:

1. **Stage 1 — `/plan` (Idea to Plan):**
   - **Addy Osmani Agent Skills (`/plan`)**
   - Large/existing codebase: run **Graphify** first to map dependencies.
   - Learning/exploring a repo: use **Understand Anything**.
2. **Stage 2 — `/grill-me` (Stress-Test Plan):**
   - **Matt Pocock Skills (`/grill-me`)** to surface edge cases, failure modes, and missing requirements.
   - Apply **Ponytail** to challenge unnecessary custom builds.
3. **Stage 3 — Implement:**
   - **Superpowers** — break the approved plan into small tasks with a test per task.
   - UI/frontend: **UI UX Pro Max** (domain styling) + **Impeccable** (remove AI design clichés).
   - Excel/Word/PDF: **Anthropic Official Skills**.
4. **Stage 4 — Test:**
   - **Addy Osmani Agent Skills (`/test`)** — run full verification and confirm all task tests pass.
5. **Stage 5 — Diagnose Bugs:**
   - **Graphify** to trace call paths instead of blind file scanning.
   - **Karpathy Rules** for a minimal, surgical fix plus a regression check.
   - **ECC (Everything Claude Code):** Load only a specific rule on demand when asked or to prevent a repeat mistake.

## Skill Usage Reporting
End every response with: **Skills used:** `skill-name` (or `None`).
