---
name: daily-reflection
description: >
  Nightly self-review for OpenClaw: backup (git add/commit/push full repo), then reflect on today’s memory + session signals,
  write durable notes to memory/YYYY-MM-DD.md and optionally memory/lessons.md.
  Trigger phrases: 每日复盘, nightly review, sync & improve, 自我进化, 今日复盘.
---

# Daily Reflection (self-improvement loop)

## Safety + scope

- **Do** write/append to `memory/YYYY-MM-DD.md` and `memory/lessons.md`.
- **Do NOT** automatically install new skills, run untrusted code, or change `SOUL.md`.
- For changes to `AGENTS.md` / `TOOLS.md` / configs: **propose a diff only**. Apply changes only if the user explicitly confirms.

## Workflow

### 1) Backup first (full repo)

From the agent workspace (`/root/.openclaw/workspace`):

1. Check git status.
2. `git add -A`
3. If there are changes, commit with message like:
   - `nightly: 2026-02-23 reflection` (use local date)
4. Try `git push`.

If push fails (no remote / auth), record the error in today’s log and continue the reflection.

### 2) Read data

- Read `MEMORY.md` (index)
- Read today’s daily log `memory/YYYY-MM-DD.md`
- Also read yesterday’s daily log if it exists.
- If needed, skim recent session history (only the parts relevant to mistakes/corrections/decisions).

### 3) Reflect (produce improvements)

Output sections:

- **What happened today (5-10 bullets)**
- **What I did well (2-5 bullets)**
- **Mistakes / friction (3-8 bullets)**
- **Concrete improvements (actionable)**
  - Prefer *small rule changes* and *tooling tweaks*.
  - For any file changes besides memory files: include a **patch/diff**.

### 4) Persist

Append a concise “Reflection Summary” to today’s `memory/YYYY-MM-DD.md`.

If any lesson generalizes, add an entry to `memory/lessons.md`:

Format: `- [Severity] Symptom → Cause → Fix (date)`

### 5) Brief to user

End with a short brief:

- Backup: success/fail + reason
- Reflection: top 3 lessons
- Next: 1-3 recommended actions (ask for confirmation if any changes are proposed)

